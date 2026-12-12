"""把 EU5 工作区构建出的模组内容同步到本仓库工作树。

维护者本机专用，协作者无需运行。同步范围只有「模组本体」：

  in_game\\ / main_menu\\ / .metadata\\ / README.txt

同步范围由 MOD_ROOTS / MOD_FILES 白名单决定：其余顶层条目一律视为仓库自有文件，永不被删改
（README.md、CHANGELOG.md、AUTHORS.md、CONTRIBUTING.md、dev\\、.github\\、.gitignore、.gitattributes）。
脚本不自动提交：同步后自行 `git status` 复核，再按 Conventional Commits 提交。

用法：
  python dev/sync_from_workspace.py --src <目录>   # 指定构建输出目录
  python dev/sync_from_workspace.py                # 读环境变量 AOSONG_SRC
  python dev/sync_from_workspace.py --dry-run      # 只报告将新增/更新/删除的文件
"""
import argparse
import filecmp
import os
import shutil
import sys

# 构建输出目录：优先取 --src，其次环境变量 AOSONG_SRC，最后按用户主目录推导。
# 不要在这里写死本机绝对路径 —— 仓库对外公开，路径里带着本机账号名。
DEFAULT_SRC = os.environ.get('AOSONG_SRC') or os.path.join(
    os.path.expanduser('~'), 'Documents', 'EU5', 'mods', 'aosong_144', 'src')
# 模组本体：只有这些顶层条目算「同步范围」，其余顶层文件是仓库自有文件，脚本一律不碰。
MOD_ROOTS = {'in_game', 'main_menu', '.metadata'}
MOD_FILES = {'README.txt'}          # 工坊包里的说明，随构建更新
KEEP = {'.git', '.gitattributes', '.gitignore', 'README.md', 'CHANGELOG.md',
        'AUTHORS.md', 'CONTRIBUTING.md', 'dev', '.github'}
REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def walk(root):
    for dp, dns, fs in os.walk(root):
        dns.sort()
        for f in sorted(fs):
            p = os.path.join(dp, f)
            yield os.path.relpath(p, root).replace('\\', '/'), p


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--src', default=DEFAULT_SRC)
    ap.add_argument('--dry-run', action='store_true')
    a = ap.parse_args()

    if not os.path.isdir(a.src):
        sys.exit('源目录不存在: ' + a.src)

    want = {rel: p for rel, p in walk(a.src)}
    have = {rel: p for rel, p in walk(REPO)
            if rel.split('/')[0] in MOD_ROOTS or rel in MOD_FILES}

    add = sorted(set(want) - set(have))
    rem = sorted(set(have) - set(want))
    upd = sorted(r for r in set(want) & set(have)
                 if not filecmp.cmp(want[r], have[r], shallow=False))

    print('仓库: %s' % REPO)
    print('来源: %s' % a.src)
    print('新增 %d / 更新 %d / 删除 %d' % (len(add), len(upd), len(rem)))
    for tag, rows in (('+', add), ('~', upd), ('-', rem)):
        for r in rows[:20]:
            print('  %s %s' % (tag, r))
    if a.dry_run:
        return

    for r in rem:
        os.remove(have[r])
    for r in add + upd:
        dst = os.path.join(REPO, *r.split('/'))
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        shutil.copy2(want[r], dst)
    # 清掉因删除而变空的目录
    for dp, dns, fs in os.walk(REPO, topdown=False):
        if os.path.abspath(dp) == os.path.abspath(REPO):
            continue
        rel = os.path.relpath(dp, REPO).replace('\\', '/')
        if rel.split('/')[0] in KEEP:
            continue
        if not os.listdir(dp):
            os.rmdir(dp)
    print('已同步，下一步: git status --short')


if __name__ == '__main__':
    main()
