# -*- coding: utf-8 -*-
import io, os, re

P = r'E:\SteamLibrary\steamapps\common\Europa Universalis V\game\in_game\map_data\definitions.txt'
MOD = r'C:\Users\HIWA\Documents\Paradox Interactive\Europa Universalis V\mod\AOSONG'
BOM = bytes([239, 187, 191])

lines = io.open(P, encoding='utf-8-sig', errors='ignore').read().split('\n')


def region_block(name):
    for i, l in enumerate(lines):
        if re.match(r'^\t*' + name + r'\s*=\s*\{', l):
            depth = l.count('{') - l.count('}')
            blk, j = [], i + 1
            while j < len(lines) and depth > 0:
                blk.append(lines[j])
                depth += lines[j].count('{') - lines[j].count('}')
                j += 1
            return blk
    return None


def land_by_province(blk):
    """-> [(area, province, [loc,...]), ...] 仅陆上"""
    out, area, cur = [], None, None
    for l in blk:
        s = l.strip()
        m = re.match(r'^([a-z0-9_]+)_area\s*=\s*\{(.*)$', s)
        if m:
            area, cur = m.group(1), None
            continue
        m = re.match(r'^([a-z0-9_]+)_province\s*=\s*\{(.*)$', s)
        if m:
            prov = m.group(1)
            if 'sea_zone' in prov or 'high_sea' in prov:
                cur = None
                continue
            toks = [t for t in m.group(2).replace('}', '').split() if not t.startswith('#')]
            out.append([area, prov, toks])
            cur = toks
            continue
        if cur is not None and s and not s.startswith('}') and not s.startswith('#'):
            cur.extend(t for t in s.split() if not t.startswith('#'))
    return out


REG = ['polynesia_region', 'micronesia_region', 'melanesia_region']
data = {r: land_by_province(region_block(r)) for r in REG}

start_path = os.path.join(MOD, r'main_menu\setup\start\GSG.txt')
raw = io.open(start_path, 'rb').read()
HAS_BOM = raw[:3] == BOM
print('原文件 BOM:', HAS_BOM)
start = (raw[3:] if HAS_BOM else raw).decode('utf-8')
nl = '\r\n' if '\r\n' in start else '\n'
print('换行:', repr(nl))


def cores_of(tag, txt):
    m = re.search(r'(?:^|\n)\s*' + tag + r'\s*=\s*\{', txt)
    i = m.end() - 1
    depth, j = 0, i
    while j < len(txt):
        if txt[j] == '{':
            depth += 1
        elif txt[j] == '}':
            depth -= 1
            if depth == 0:
                break
        j += 1
    body = txt[i:j]
    m2 = re.search(r'our_cores_conquered_by_others\s*=\s*\{', body)
    k = m2.end() - 1
    depth, s = 0, k
    while s < len(body):
        if body[s] == '{':
            depth += 1
        elif body[s] == '}':
            depth -= 1
            if depth == 0:
                break
        s += 1
    return {t for t in re.split(r'\s+', body[k:s]) if t and t not in ('{', '}') and not t.startswith('#')}


GSI = cores_of('GSI', start)

LABEL = {'polynesia_region': '波利尼西亚 polynesia_region',
         'micronesia_region': '密克罗尼西亚 micronesia_region',
         'melanesia_region': '美拉尼西亚 melanesia_region（东海 GSI 的核心已剔除）'}

body = []
total = 0
for r in REG:
    body.append('\t\t\t# ===== ' + LABEL[r] + ' =====')
    for area, prov, locs in data[r]:
        if r == 'melanesia_region':
            locs = [x for x in locs if x not in GSI]
        if not locs:
            continue
        total += len(locs)
        for i in range(0, len(locs), 9):
            chunk = locs[i:i + 9]
            tag = '\t#%s_province' % prov if i == 0 else ''
            body.append('\t\t\t' + ' '.join(chunk) + tag)
    body.append('')

while body and body[-1] == '':
    body.pop()

block = []
block.append('\tGSL = { # 大洋')
block.append('\t\tour_cores_conquered_by_others = {')
block.extend(body)
block.append('\t\t}')
for x in ['expl_mongols', 'expl_GSG', 'chinese_monarchy', 'expl_silk_road_west',
          'expl_silk_road_center', 'expl_silk_road_east']:
    block.append('\t\tinclude = "%s"' % x)
block += [
    '\t\tgovernment = {',
    '\t\t\ttype = monarchy',
    '\t\t}',
    '\t\tcourt_language = song_mandarin_dialect',
    '\t\tliturgical_language = classical_chinese_language',
    '\t\tcountry_rank = rank_kingdom',
    '\t\tcapital = o_ahu',
    '\t\tflag = "GSL"',
    '\t\tcountry_name = "GSL"',
    '\t}',
]

if 'GSL = { # 大洋' in start:
    print('[SKIP] 已存在 GSL 块')
else:
    anchor = 'country_name = "GSK"'
    i = start.find(anchor)
    assert i > 0, 'GSK anchor not found'
    close = start.find('}', start.find('\n', i))
    ins = close + 1
    start = start[:ins] + nl + nl.join(block) + nl + start[ins:]
    io.open(start_path, 'wb').write((BOM if HAS_BOM else b'') + start.encode('utf-8'))
    print('[OK] 已插入 GSL 块')

chk = io.open(start_path, encoding='utf-8-sig').read()
print('地点总数:', total)
print('块行数:', len(block))
print('start 文件行数:', len(chk.split(nl)))
print('{ 数:', chk.count('{'), '} 数:', chk.count('}'), 'diff=', chk.count('{') - chk.count('}'))
print('BOM 保持:', io.open(start_path, 'rb').read(3) == BOM, ' 原为', HAS_BOM)
