"""在澳宋仓库运行 python dev/check_scripts.py。仅使用标准库，不写文件。"""
from collections import Counter
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
TOKEN = re.compile(r'"(?:[^"\\]|\\.)*"|#[^\n]*|[{}]')
DEFINITION = re.compile(r'^\s*([\w.:+-]+)\s*=\s*\{')
LOC_KEY = re.compile(r'^ ([\w.-]+):')
EVENT_ID = re.compile(r'^\w+\.\d+$')


def scan(path, text, errors):
    """跳过注释和引号内容。只索引根块，嵌套的选项和多标签允许重复。"""
    depth = 0
    current = None
    lines = []
    for number, line in enumerate(text.splitlines(), 1):
        code = TOKEN.sub(lambda m: m[0] if m[0] in ('{', '}') else '', line)
        if depth == 0 and (match := DEFINITION.match(code)):
            current = (match[1], f'{path}:{number}')
            lines = []
        if current:
            lines.append(code)
        depth += code.count('{') - code.count('}')
        if depth < 0:
            errors.append(f'{path}:{number} 多余的右括号')
            return
        if depth == 0 and current:
            yield current[0], current[1], '\n'.join(lines)
            current = None
    if depth:
        errors.append(f'{path} 未闭合的块数 {depth}')


def check_history(body, where, errors):
    window = re.search(r'dynamic_historical_event\s*=\s*\{([^}]*)', body)
    if not window:
        return
    if not re.search(r'\bhas_or_had_tag\s*=\s*GSG\b', body):
        errors.append(f'{where} 缺澳宋历史标签限制')
    for key, op in [('from', '>='), ('to', '<')]:
        date = re.search(rf'\b{key}\s*=\s*([\d.]+)', window[1])
        if date and not re.search(r'current_date\s*' + op + r'\s*' + re.escape(date[1]) + r'\b', body):
            errors.append(f'{where} 核对 {key} 与事件自身的日期门槛')


def check_polity(db, loc, source, errors):
    for axis in ('hr', 'tax', 'army', 'edict'):
        for index in range(5):
            key = f'asp_set_{axis}_{index}'
            body = db.get(('scripted_effects', key), '')
            expected = rf'name\s*=\s*asp_{axis}\s+value\s*=\s*{index-2}\b'
            if not re.search(expected, body) or f'asp_lock_{axis}' not in body or 'asp_sync_policies' not in body:
                errors.append(f'{key} 位置、冷却或同步缺失')

    for axis, start, end in [('hr', 0, 5), ('tax', 0, 5), ('army', 0, 5),
                             ('edict', 0, 5), ('adm', 1, 21), ('dip', 1, 21), ('mil', 1, 21)]:
        for i in range(start, end):
            key = f'aosong_polity_{axis}_{i}'
            if ('static_modifiers', key) not in db or 'STATIC_MODIFIER_NAME_' + key not in loc:
                errors.append(f'{key} 缺修正定义或简中名称')

    # 同一参数化效果的各处调用必须传齐形参。
    for (kind, name), body in db.items():
        if kind != 'scripted_effects' or not name.startswith('asp_'):
            continue
        params = set(re.findall(r'\$(\w+)\$', body))
        if not params:
            continue
        calls = re.findall(rf'\b{name}\s*=\s*\{{([^{{}}]*)\}}', source)
        if not calls or any(Counter(re.findall(r'(\w+)\s*=', args)) != Counter(params) for args in calls):
            errors.append(f'{name} 检查形参和调用处 {sorted(params)}')

    references = re.findall(r'\b(?:id|trigger_event_non_silently)\s*=\s*(asp\w*\.\d+)\b', source)
    for key in sorted(set(references)):
        if ('event', key) not in db:
            errors.append(f'{key} 缺事件定义')


def main():
    errors, db, origins, loc, polity = [], {}, {}, {}, []
    counts = Counter()
    for tree in ('in_game', 'main_menu'):
        for file in sorted((ROOT / tree).rglob('*')):
            if file.suffix not in ('.txt', '.gui', '.yml'):
                continue
            path = file.relative_to(ROOT).as_posix()
            raw = file.read_bytes()
            text = raw.decode('utf-8-sig')
            counts[file.suffix] += 1
            if file.suffix == '.yml':
                if not raw.startswith(b'\xef\xbb\xbf') or b'\r' in raw or not text.startswith('l_simp_chinese:'):
                    errors.append(f'{path} 检查 BOM、LF 和语言头')
                for i, line in enumerate(text.splitlines(), 1):
                    if match := LOC_KEY.match(line):
                        if match[1] in loc:
                            errors.append(f'{path}:{i} 简中键 {match[1]} 重复于 {loc[match[1]]}')
                        loc[match[1]] = f'{path}:{i}'
                continue
            if 'AOSONG_polity' in path:
                polity.append(re.sub(r'#.*', '', text))
            for key, where, body in scan(path, text, errors):
                if file.suffix != '.txt':
                    continue
                if '/events/' in path and EVENT_ID.match(key):
                    kind = 'event'
                    if '/AOSONG_DHE/' in path:
                        check_history(body, where, errors)
                elif '/common/' in path:
                    kind = path.split('/common/')[1].split('/')[0]
                    if kind == 'on_action':
                        continue  # 引擎将多个同名脉冲的子入口合并。
                else:
                    continue
                if (kind, key) in origins:
                    errors.append(f'{where} {key} 重复于 {origins[kind, key]}')
                origins[kind, key] = where
                db[kind, key] = body

    check_polity(db, loc, '\n'.join(polity), errors)
    print(f"规则及数据 {counts['.txt']}，界面 {counts['.gui']}，本地化 {counts['.yml']}，"
          f"事件 {sum(kind == 'event' for kind, _ in db)}，简中键 {len(loc)}，问题 {len(errors)}")
    for error in errors:
        print(error)
    return int(bool(errors))


if __name__ == '__main__':
    sys.exit(main())
