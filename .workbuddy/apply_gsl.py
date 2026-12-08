# -*- coding: utf-8 -*-
"""为 AOSONG 添加「大洋」(GSL) 太平洋可成立国家 —— 幂等写入脚本"""
import io, os, sys

MOD = r'C:\Users\HIWA\Documents\Paradox Interactive\Europa Universalis V\mod\AOSONG'


def read_text(path):
    with io.open(path, 'r', encoding='utf-8-sig', newline='') as f:
        return f.read()


def write_text(path, text):
    # 保留原换行风格
    nl = '\r\n' if '\r\n' in text else '\n'
    with io.open(path, 'w', encoding='utf-8', newline='') as f:
        f.write(text)


def append(path, block, marker, label):
    p = os.path.join(MOD, path)
    txt = read_text(p)
    if marker in txt:
        print(f'[SKIP ] {label}  (已存在)')
        return
    nl = '\r\n' if '\r\n' in txt else '\n'
    if not txt.endswith(('\n', '\r\n')):
        txt += nl
    txt += block.replace('\n', nl)
    if not txt.endswith(nl):
        txt += nl
    write_text(p, txt)
    print(f'[OK   ] {label}')


# ---------------- A. 可成立国家定义 ----------------
FORMABLE = '''
DAYANG_f = { # 大洋 — 太平洋帝国（仅大宋可成立）
	level = 5
	required_locations_fraction = 0.5
	rule = plausible

	potential = {
		has_or_had_tag = GSG
	}

	allow = {
		NOT = { tag = GSL }
	}

	name = GSL
	flag = GSL
	adjective = GSL_ADJ
	tag = GSL
	color = map_GSL

	regions = {
		polynesia_region
		micronesia_region
		melanesia_region
	}
	form_effect = {
	}
}
'''
append(r'in_game\common\formable_countries\00_formable_countries.txt',
       FORMABLE, 'DAYANG_f', '可成立国家: DAYANG_f (00_formable_countries.txt)')

# ---------------- B. tag 定义 ----------------
TAGDEF = '''GSL = {\t#大洋
\tcolor = map_GSL
\tcolor2 = rgb { 36 96 148 }
\tculture_definition = song_culture
\treligion_definition = sanjiao
}
'''
append(r'in_game\setup\countries\GSG.txt',
       TAGDEF, '\nGSL = {', 'tag 定义: GSL (in_game/setup/countries/GSG.txt)')

# ---------------- D. 旗帜定义 ----------------
FLAGDEF = '''GSL = { # 大洋
\tflag_definition = {
\t\tcoa = GSL_dragon
\t\tpriority = 1
\t}
}
'''
append(r'main_menu\common\flag_definitions\GSG_flag_definitions.txt',
       FLAGDEF, 'coa = GSL_dragon', '旗帜定义: GSL (flag_definitions)')

# ---------------- E. 纹章 COA ----------------
COA = '''
GSL_dragon = { # 大洋 — 海中帝国
\tpattern = "pattern_solid.dds"
\tcolor1 = hsv360 { 208 75 55 }
\tcolor2 = "white_secondary"
\tcolor3 = "yellow"

\tcolored_emblem = {
\t\ttexture = "ce_border_thin_line_inner.dds"
\t\tcolor1 = "yellow"
\t\tcolor2 = "white_secondary"
\t}
\tcolored_emblem = {
\t\tcolor1 = "red"
\t\tcolor2 = "white"
\t\ttexture = "ce_celestial_body.dds"
\t\tinstance = { position = { 0.22 0.26 } scale = { 0.34 0.34 } }
\t}
\tcolored_emblem = {
\t\tcolor1 = "yellow"
\t\tcolor2 = "white"
\t\tcolor3 = "red"
\t\ttexture = "ce_imperial_dragon.dds"
\t\tinstance = { position = { 0.60 0.52 } scale = { 0.72 0.72 } }
\t}
\tcolored_emblem = {
\t\tcolor1 = "white"
\t\tcolor2 = "white"
\t\ttexture = "ce_celestial_body.dds"
\t\tinstance = { position = { 0.22 0.78 } scale = { 0.28 0.28 } }
\t}
}
'''
append(r'main_menu\common\coat_of_arms\coat_of_arms\GSGFlag.txt',
       COA, 'GSL_dragon', '纹章: GSL_dragon (GSGFlag.txt)')

# ---------------- F. 本地化 ----------------
LOC = ''' GSL: "大洋"
 GSL_ADJ: "大洋"
'''
append(r'main_menu\localization\simp_chinese\AFcountry_names_l_simp_chinese.yml',
       LOC, 'GSL_ADJ:', '本地化: GSL (AFcountry_names_l_simp_chinese.yml)')

# ---------------- C. 地图颜色（插入 colors 块内） ----------------
p = os.path.join(MOD, r'main_menu\common\named_colors\GSG.txt')
txt = read_text(p)
if 'map_GSL' in txt:
    print('[SKIP ] 地图颜色: map_GSL (named_colors/GSG.txt)  (已存在)')
else:
    nl = '\r\n' if '\r\n' in txt else '\n'
    anchor = 'map_GSG = rgb { 141 35 41 }'
    assert anchor in txt, 'named_colors anchor not found'
    txt = txt.replace(anchor, anchor + nl + nl + '\tmap_GSL = rgb { 36 96 148 }', 1)
    write_text(p, txt)
    print('[OK   ] 地图颜色: map_GSL (named_colors/GSG.txt)')

print('\n=== 完成 ===')
