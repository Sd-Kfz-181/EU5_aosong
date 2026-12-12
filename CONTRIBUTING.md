# 协作指南

本仓库是《崖山之后——澳宋传》（创意工坊 [3659397934](https://steamcommunity.com/sharedfiles/filedetails/?id=3659397934)）
的开发仓库，原作者为主作者。协作者按「分支 → Pull Request」提交，合并前请保证默认分支随时可打包。

## 分支

| 分支 | 用途 |
| --- | --- |
| `main` | 唯一主干，也是默认分支，跟随游戏 1.4.10 |
| `feat/*` `fix/*` `docs/*` | 主题分支，改完开 PR 指向 `main` |

## 仓库结构

仓库根目录就是模组目录本身：

| 路径 | 内容 |
| --- | --- |
| `in_game\` | 规则层：事件、决议、法律、政府改革、建筑、兵种、地图与省份数据、本地化 |
| `main_menu\` | 启动层：开局剧本、旗章、GUI、界面本地化 |
| `.metadata\` | 模组元数据与缩略图（`version` 是唯一版本来源） |
| `README.txt` | 随包发给玩家的说明 |
| `CHANGELOG.md` | 版本沿革，与 tag 一一对应；CI 取本版段落作 Release 正文 |
| `dev\` | 维护者本机用的同步脚本，协作者无需使用 |

新文件放在与游戏一致的路径下；覆盖原版文件时，在文件头写清改了什么、为什么。

## 怎么改

- **数据 / 本地化 / 事件**：直接改对应文件，改完在 PR 描述里写「测了什么、没测什么」。
- **本地化**：文件名必须是 `*_l_<语言>.yml`（写成 `_zh.yml` 会被整份跳过且零报错）；
  必须 **UTF-8 BOM + LF**；首行语言头（`l_simp_chinese:`），键在其下缩进 1 空格。
- **事件**：必须有 `outcome = neutral|positive|negative`；事件文件里**不能**用
  `INJECT:` / `REPLACE:`。事件 `option` 直接写效果，不要再套 `effect = { }`。
- **按键型数据库**（`common\heir_selections` 等）跨文件同名 key 会被丢弃 → 用
  `REPLACE:` 整块替换，派生块（`*_map`）也要一起。
- **池 / 表类脚本 map**（如 `coat_of_arms\template_lists\` 的根键）跨文件同名会**整份覆盖**
  原版且不报错，症状是载入期崩游戏 → 要把原版整份拷进来再追加，不要另起一份只写新增条目。
- **数值口径**：尽量写游戏内官方简中名（如「官僚部门维护效率」「最大识字率」），脚本键名放附录。

## 分支与提交

> **协作者分两种走法**：有 **Write** 权限的可以直接在本仓库开分支推；只有 **Read**
> 的请走下面的 **fork + PR**，效果一样。

### 有 Write：本仓库开分支

```bash
git switch -c feat/<主题>        # 或 fix/<主题>
# …改…
git status --short && git diff   # 自查改动面
git add <具体文件>
git commit -m "feat(voyage): 宝船远航增加返航结算提示"
git push -u origin feat/<主题>
```

### 只有 Read：fork + PR

```bash
# 1. 在 GitHub 上 fork 本仓库到自己的账号（网页右上角 Fork）
git clone git@github.com:<你的账号>/EU5_aosong.git
cd EU5_aosong
git remote add upstream git@github.com:Sd-Kfz-181/EU5_aosong.git

# 2. 从主干开分支
git fetch upstream
git switch -c fix/<主题> upstream/main
# …改…
git add <具体文件>
git commit -m "fix(loc): 补 12 条兵种维护名"

# 3. 推到自己的 fork，在网页上开 PR 指向 Sd-Kfz-181/EU5_aosong:main
git push -u origin fix/<主题>
```

后续跟进上游：`git fetch upstream && git rebase upstream/main`，再 `git push -f` 到**你自己的
fork**（这条 force 只作用于你的 fork，安全）。

### 提交约定

- 提交信息用 **Conventional Commits**：`type(scope): 中文说明`，正文写「为什么」；
  复现步骤、权衡、未验证项放正文。
- `type` 取 `feat` / `fix` / `docs` / `refactor` / `perf` / `test` / `chore` / `build` / `ci`。
- **一个提交一个主题**；版本号变更单独一条 `chore(release): x.y.z`。
- 不提交：`*.zip`、打包中间产物、编辑器配置、带本机绝对路径的草稿。

## 字节稳定

`.gitattributes` 已设 `* -text`（禁止行尾转换），本地化文件依赖 **BOM + LF**，脚本与 `.md`
一律无 BOM、LF。提交前如果 `git status` 显示某个整文件都在改动，多半是编辑器把行尾或 BOM
改了 —— `git checkout -- <文件>` 撤回后重改，别把这种 diff 混进功能提交。
自查：`git ls-files --eol | grep -c w/crlf` 应为 0。

## 测试

1. 把仓库根（`in_game\`、`main_menu\`、`.metadata\` 这一层）放到
   `…\Documents\Paradox Interactive\Europa Universalis V\mod\aosong_144\`；
2. 启动器里启用，游戏版本 **1.4.10**，语言简体中文；
3. 开局跑一遍改动涉及的功能，看 `…\Europa Universalis V\logs\error.log`；
4. PR 里写：改了什么、怎么验的、`error.log` 有没有新增报错（贴关键行）。

**没做实机验证的改动必须注明**，不要写成「已验证」。

## 版本与发版

- 版本号只改 `.metadata\metadata.json` 的 `version`；
- 正式版为 `x.y.z`，预览版为 `<下一号>betaN`（如 `2.1.27beta1`），不要为文案或小修直接推正式号；
- 发版前置：`CHANGELOG.md` 顶部有本版段落，标题格式 `## v<版本> · <一句话>`，
  CI 取该段作 Release 正文与标题；
- **该段落玩家会原样读到**：只写玩法、数值与已知限制；脚本键名、文件路径、日志行数、
  自检脚本名这类工程细节写在 PR 描述或维护者文档里，不进 CHANGELOG；
- 发版：提交 `chore(release): x.y.z` → `git tag -a vx.y.z -m "…"` → `git push origin vx.y.z`，
  `.github/workflows/release.yml` 会自动打包（只收 `in_game` / `main_menu` / `.metadata` /
  `README.txt`）并发布。标签名必须等于 `v` + 元数据版本，否则工作流直接失败；
- 带 `beta` / `alpha` / `rc` 的标签自动发成 **Pre-release**，不会顶掉最新正式版；
- **创意工坊只上传最新正式版**；预览版只在 Releases 里发 Pre-release，不上工坊，
  也不建议用它跑长期存档；
- **已发布的 tag 不移动、不重建**。

## 维护者本机同步

模组内容在本地构建目录里生成，再由 `dev\sync_from_workspace.py` 同步进仓库：

```bash
python dev\sync_from_workspace.py --dry-run            # 只看会新增/更新/删除什么
python dev\sync_from_workspace.py --src <构建输出目录>  # 不传 --src 时读环境变量 AOSONG_SRC
```

脚本只同步模组本体（`in_game\` / `main_menu\` / `.metadata\` / `README.txt`），仓库自有文件一律不动；
它也不提交，同步后自行 `git status` 复核。

## PR 检查表

- [ ] 只改该主题相关的文件，没有夹带格式重整
- [ ] 本地化文件 `*_l_<语言>.yml` + BOM + LF
- [ ] 事件有 `outcome`，没在事件里用 `INJECT:`/`REPLACE:`
- [ ] 覆盖原版的文件头写了改动说明
- [ ] 提交信息符合 `type(scope): 中文说明`，正文写了「为什么」
- [ ] 写清测试方式与未验证项
- [ ] 没有提交 `*.zip` 或中间产物
