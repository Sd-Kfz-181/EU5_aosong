崖山之后——澳宋传 自用版（1.4.x 适配）v2.1.14
================================================

来源：创意工坊 3659397934「崖山之后——澳宋传」
      作者 2026-10-30 08:17 静默更新（版本号仍写 1.4.4，未改 metadata；
      文件数与 2026-10-27 版同为 266，实改 11 个文件）。
      上一版 2026-10-27 13:53，再上一版 2026-10-26。
本包 = 作者新版底本的全部玩法内容 + 我方增量，未增删原 mod 的玩法设计。

一、版本沿革
  v1.8 = 同步 1.4.9（2026-11-18）：原版把宫廷法条的名额判定改成
      subtract = lieutenancies_in_governor_pool（新 script value 在
      script_values/building_caps.txt），本包以 1.4.9 原版整份重基
      laws/00_monarchy.txt，并把作者自加的 aozhouxingzai 政策插回
      royal_court_customs_law 末尾（law 右括号之内）。其余 3 个被 1.4.9 改到的
      文件（可成立国家 / 地图模板 / 开局人口）仍按作者 1.4.4 底本，逐键校验全部
      有效，只是不跟 1.4.5–1.4.9 的原版平衡。实机单独加载：挂载正常、无解析级错误。
  v1.7 = 按链路审查报告修 4 个断点 + 12 条警告：南渡解锁改 IO 作用域、
      八律加 IO 闸、天朝行动改用 has_or_had_tag 并按面板实扣礼金、迁徙改
      0.10 / 10 月、写点补全；overlay 共 41 文件（31 改写 + 3 行尾规整 + 1 图标
      + 6 新增）。审查依据见 .agents\docs\aosong-audit-2026-11-04.md。
  v1.6 = 同步 1.4.7 原版两个 laws（00_monarchy 的 Itinerant Court 清理段、
      01_common 的 stavraton 金币通胀行），成品固化进 overlay。
  v1.5 = 换底本到作者 2026-10-30 静默更新版，并撤下 4 个已被上游吸收的
      建筑覆盖件（overlay 30 → 26 文件）。底本变化见「二·补」。
  v1.4 跟 v1.3 的区别
  1. 换了底本：v1.3 建在作者 2026-10-21 的副本上（我们自己打了一堆修复补丁）；
     v1.4 直接以作者 2026-10-27 的 1.4.4 版为底 —— 因为他已把我们 v1.0–v1.3
     报上去的适配修复基本都吸收了：
       · 开局剧本搬进 setup/1337（引擎只认 bookmark 的 setup_folder）
       · 856 条地点汉名改键 .mandarin_language → .song_mandarin_dialect
       · price 类型、官僚修正图标、法体系、可成立国家、澳洲气候、3 个 GUI、
         殖民特许、红巾军以原版为底重基（作者自述：418 组报错清到 111 组）
       · 06_pops.txt 末尾缺的那个 } 也补上了（我方 v1.3 里还缺，见三.1）
     因此 v1.4 不再需要旧生成器里那 30 多个字符串补丁，改为「作者底本 + overlay」。

  2. 在他的新底本上重新合并我方增量（逐项见第三节）。重点：
     · 作者这轮为了回滚「增量补丁」实验，从备份恢复了 37 个整份覆盖文件，
       连带把「变身中华（CHI）之后仍然有效」的门控整批改回了裸 tag = GSG。
       这会让玩家在承继大统（tag 变 CHI）之后：京畿衙署等建筑不可造、
       思潮事件不再触发、 peasants 特权与帝国称号失效、澳洲爆出红巾军。
       本版把这 5 个文件的门控改回
         OR = { tag = GSG  AND = { tag = CHI  has_or_had_tag = GSG } }
       （既排除从大宋析出的藩属，也放行变身后的本朝）。
       原先另有 4 个建筑文件也属此类，2026-10-30 已被作者自行吸收，故撤出 overlay。
     · 我方独有的 39 个动作消息类型注册仍为他所缺（他自述「还差 49 条消息类型」）。

  3. 顺手吸收了他这轮真正修好的东西：
     · 06_pops.txt 补上缺失的 }
     · AOSONG_military.txt「岛屿之间有寇」事件压外商私掠的那一段
     · aosong_nandu.gui 的注释与缩进、AOSONG_ocean loc 的换行
     · town_buildings 里 1.4.4 新增的 icon_type / icon（两个维护 PM 的图标）

二、归档说明（为什么不直接跟工坊）
  工坊原版每轮更新都可能重新覆盖这些文件；本包把「我方增量」集中放在项目的
  overlay/ 目录里，由 tools/build_aosong_144.py 一步合成 src/，
  这样下次上游再动，只需要重跑生成器即可看出哪些增量被作者吸收了。

二·补、2026-10-30 上游静默更新（版本号未变，实改 11 个文件）
  作者通篇未改 metadata 版本号（仍 1.4.4），文件数也没变（266），只有文件内容与
  目录 mtime 变化，容易被误当成「没更新」。本次实改：
    · 4 个建筑文件 —— 吸收我方的变身 CHI 门控（见三.1 末段），并去掉 5 座建筑的
      has_variable 双门控（改为纯科技解锁）。
    · laws/01_common.txt —— 交子（aosong_jiaozi）补 paper / silver / copper 三种
      *_used_for_minting 与各自通胀权重，修「选了交子铸币收入为 0」。
    · laws/AOSONG_zhangcheng.txt、laws/GSG_laws.txt ——按集权程度给 5 条法条加
      monthly_political_influence_gain_modifier（议院/禁党/新党 +10%，谘议 +5%，
      旧党 −5%）。
    · map_data/location_templates.txt —— worora、yolngu 的 raw_material 改 copper
      （配合交子补铜矿）。
    · 两个本地化文件 + 说明.txt（说明.txt 不进包）。
  以上 7 个文件我方本就没有 overlay，重建即自动跟上，无需手工合并。

三、我方增量清单（overlay/ 逐项，也就是给作者的合并建议）
  1. 变身中华（CHI）门控兼容 —— 3 个文件（本类原有 9 个文件：4 个建筑文件已被
     作者 2026-10-30 版自行吸收；2 个思潮文件于 2026-11-27 随「首都自动灌 100%
     思潮」机制整套移除，见第 24 条）
       in_game/common/customizable_localization/country_ranks.txt       2 处
       in_game/common/estate_privileges/GSG_estate.txt                  2 处
       in_game/common/situations/red_turban_rebellions.txt              1 处
     写法要点：不能只写 has_or_had_tag = GSG（从大宋析出的藩属也算「曾为 GSG」），
     也不能照抄原版 OR = { has_or_had_tag = ENG has_or_had_tag = GBR }（原版大明
     同为 CHI 但不曾为 GSG）；变身分支必须同时限定 tag = CHI。

     ※ 2026-10-30 上游已吸收的部分（我方 overlay 已撤，不再重复维护）：
       AOSONG_capital_buildings.txt / AOSONG_special_buildings.txt /
       town_buildings.txt / zGSG_buildings.txt
       作者用与我们完全相同的三态判定式重写了这 4 个文件
         OR = { tag = GSG  AND = { tag = CHI  has_or_had_tag = GSG } }
       （连「不能只写 has_or_had_tag」的理由都写在注释里），并进一步做了一件
       我们没做的事：把 anfusi / yamen / gongsuo / yanhaizhizhisi / huangcheng
       这 5 座建筑的 has_variable 双门控去掉，改为纯「科技即解锁」。
       此前我方 overlay 会把 has_variable 加回去，等于抵消他这轮修复。
       撤掉后这 4 个文件与上游逐字节相同。
  2. 大宋专属称号（6 键）—— country_ranks.txt 的三个 CL 分支 + AOSONG_titles loc：
     太子／皇太女／皇夫／皇后／摄政／太后。作者这轮把分支和 loc 一起删了，
     连不变身时也不显示。
  3. 宋式姓名池 —— AF00_china.txt 的 262 个 name_GSG_* 引用（男名／女名／朝代／平民）
     + AOSONG_mandarin_names loc 190 键（作者这轮成对删除）。
  4. 39 个动作的消息类型注册（117 个顶层块）+ 487 条中文文案。
  5. regencies/00_republican_election.txt：给共和选举的 start_effect 加
     limit = { culture = culture:song_culture }，兜底 create_character 补 culture /
     religion —— 否则南洋十二国（GSA–GSM，song_culture）释放后选出非宋文化领袖。
     注意：这个文件与 1.4.4 原版并不相同（2702 B vs 744 B），不是「多余覆盖」。
  6. （已废除，1.4.5 起不再需要）原先作者补了 convert_religion_effect_tt、
     colonial_revolution_never_ends_tt 两条「原版引用但简中缺失」的 tooltip；
     1.4.5 官方简中已自带这两键（situations_l_simp_chinese.yml:1022、
     religion_l_simp_chinese.yml:41），本版整段删除，让官方译文生效。
  7. 效果作用域包裹：AOSONG_artworks / AOSONG_flavor 的 add_cultural_tradition 包
     culture = { }，aosong_nandu_milestones 的 add_pop_satisfaction 包 every_pop = { }、
     change_province_food_percentage 包 every_province = { }。
  8. GSG_casus_belli.txt：cb_GSG_hainan 补 province = { area = area:haibei_hainan_area }。
  9. README.txt（本文件）。

  10. 【2026-10-29 复查新增，三处 1.4.5 同步】
      · in_game/common/international_organizations/middle_kingdom.txt
        补回原版第 2 行的 situation_relevant = 100。作者的覆盖件从 old 底本抄来时
        漏了这一行，会让天朝在「局势」相关排序里权重归 0。
      · in_game/common/customizable_localization/international_organizations.txt
        补回原版 :429-451 的 TRIPLE_UNION_NAME 分支。三强联合（第三强国实力也
        超过总实力 25%）本该叫出三个国名，缺此块会退化为通用名 union。
        归因：作者底本停留在旧原版（四个上游快照 sha256 前 16 位全是
        b785ddcfb4d9accd），非我方 overlay 引入。简中 loc 原版自带该键
        （international_organizations_l_simp_chinese.yml:1028），无需补。
      · in_game/common/generic_actions/aosong_nan_tianchao.txt
        修真 bug：policy nan_military_examination（「增设武科」）永不可解锁。
        作者把原版 policy military_examination 改名为南天朝专用版
        （laws/20_nan_tianchao.txt:1442 定义、:1468 用
        international_organization_has_unlocked_policy_trigger 读取），
        却漏抄原版 flavor_chi.57 事件 option a 里的写点
        international_organization_unlock_policy_effect —— 全 mod 对该 effect
        零引用，导致这条律令永远灰色。日志连续 6 份（error.log + error.1–5）
        都报：Variable 'unlocked_policy_nan_military_examination' is used but
        is never set（引擎还提示 Possible match:
        'unlocked_policy_military_examination'）。
        修法：在科举行动 aosong_conduct_nan_keju 的 effect 里，按原版同一门槛
        （在任者 mil >= 90 且尚未解锁）补上 unlock 写点，只解锁、不自动颁行。
        实机复测：该报错 6 份日志 → 0。

  11. 【2026-10-30 复查新增：跟上作者「科技即解锁」的文案与死变量】
      · 作者的 10-30 第九节把 anfusi / yamen / gongsuo / yanhaizhizhisi /
        huangcheng 五座建筑从 has_variable = aosong_unlock_* 改成只看
        has_advance（地方治理 / 广布王化），但事件选项的提示文案没跟着改，
        仍在承诺「解锁某建筑」，玩家会以为是这次选项给的：
          main_menu/localization/simp_chinese/AOSONG_events_l_simp_chinese.yml
            :66  aosong_society.3.a_tt（anfusi）
            :95  aosong_economy.2.a_tt（gongsuo）
            :184 aosong_military.3.a_tt（yanhaizhizhisi）
          main_menu/localization/simp_chinese/AOSONG_restoration_l_simp_chinese.yml
            :80  aosong_restoration.6.yamen_tt（yamen）
        四条统一改成「今后可于某处自建（须先通【地方治理】科技）」，
        与实际门控一致；huangcheng 的 aosong_restoration.10.building_tt
        写的是「立即起造、此次不计费」，本就不涉解锁，未动。
      · 上述五座建筑原有的 10 处 set_variable = aosong_unlock_* 已成空操作
        （没有任何建筑再读），一并删除，{ } 收掉后选项 b 的
        custom_tooltip = { text = … ; set_variable = … } 改为单键形式，
        显示文本不变：
          in_game/events/AOSONG_DHE/AOSONG_society.txt（anfusi，:240/:253）
          in_game/events/AOSONG_DHE/AOSONG_economy.txt（gongsuo，:163/:184）
          in_game/events/AOSONG_DHE/AOSONG_military.txt（yanhaizhizhisi，:244/:282）
          in_game/events/AOSONG_DHE/AOSONG_restoration.txt（yamen :668/:682、
                                                          huangcheng :923/:947）
        效果：日志里「is set but is never used」的变量从 14 个降到 9 个
        （剩下 9 个是作者刻意留的天朝律／羁縻记号，见下方说明），
        实机 error.log 的 jomini_effect.cpp:1160 从 14 条降到 9 条、
        对应的 :1207 Possible match 噪声同步减少。
      · 另外 14 个解锁变量（boguyuan / dalisi / danei / guozijian / jiageku /
        liubuyamen / sansiyuan / shibogang / shibosi / shuishifu / shumiyuanfu /
        sifangguan / sitianjian / zhengshitang）建筑侧仍在读、读写配对完好，
        相关文案（如 aosong_flavor.4.a_tt 的「解锁[ danei ]」）仍然正确，未动。

  12. 【2026-11-03，1.4.7 同步】原版 laws 两处 —— 2 个文件
       in_game/common/laws/00_monarchy.txt    1.4.7 在 royal_court_customs_law 里新增
                                              Itinerant Court 的 local_governor 清理段；
                                              本包以 1.4.7 原版为底，回插作者自加的
                                              aozhouxingzai 政策（必须插在 law 右括号之内）
       in_game/common/laws/01_common.txt      stavraton_coin_policy 补 1.4.7 新增的
                                              goods_gold_impacts_inflation = -1.0；
                                              其余 74 处差异是作者有意删减，勿动

  13. 【2026-11-18，1.4.9 同步】原版 laws 一处 —— 1 个文件
       in_game/common/laws/00_monarchy.txt    1.4.9 把 royal_court_customs_law 里
                                              local_governor 超额的判定从
                                              「if = { limit = { NOT = { has_dlc = D009 } }
                                              subtract = total_building_levels_including_construction:lieutenancy }」
                                              改成 subtract = lieutenancies_in_governor_pool；
                                              本包以 1.4.9 原版整份重基，回插 aozhouxingzai 政策
       （说明：1.4.9 没有动 01_common.txt，v1.6 的 stavraton 修法继续沿用。）

  14. 【2026-11-25 平衡批次】11 个数值覆盖文件（只调数值，不改机制、不改门控）——
      逐文件逐键见 .agents\docs\aosong-balance-changelist.md：
        in_game/common/unit_types/GSGunit.txt
            水师六代按代付耗材（light_ship_1..6）、重骑回普通档 + 属性下调（工期 0.25）、
            轻骑侧翼/速度递减、海军 age5/6 炮 20→10、弩 +0.20/甲士 −0.10+防侧翼/铳 +0.10
        in_game/common/bureaucracies/GSG_bureaucracies.txt
            布政使司 global_monthly_literacy 1 → 0.05（百分比口径笔误）
        in_game/common/subject_types/GSG_subject_types.txt
            四属国单轴（都护军事/宣慰同化/巡检贸易/经略殖民）；都护·宣慰·巡检删 government = republic；
            吞并 speed 2→1 / stall 0→125
        main_menu/setup/templates/GSG_monarchy.txt
            开局贵族特权 nobles_land_rights → + scholar_officials + nobility_council（1→3 条）
        in_game/common/government_reforms/GSG_reforms.txt
            三司 bureaucracy_slots 3→1、中书门下 reform_slots 2→1、海外天子 trade_range 0.2→0.4
        in_game/common/advances/country_GSG.txt
            贸易范围与商人上调（外交的教训 0.50、南洋贸易 +0.25、市舶新制）、火器 0.20/0.15、
            军器监 +army_artillery_power 0.15 +artillery_bonus_vs_fort 1、广布王化传教→同化
        in_game/common/laws/GSG_laws.txt                旧党传教 0.2 → 0
        in_game/common/religious_aspects/AOSONG_sanjiao.txt  华夷信条 传教 0.1 → 同化 0.1
        in_game/common/religions/buddhist.txt            三教本体 传教 −0.15 / 同化 +0.15
        in_game/common/building_types/AOSONG_capital_buildings.txt
            市舶司商人力量/容量 0.10 + 贸易范围 0.10；司天监 monthly_towards_innovative 1 → 脚本值 0.1
        in_game/common/building_types/AOSONG_special_buildings.txt
            市舶港商人容量/力量 0.25/0.20 + 贸易范围 0.10
      另：in_game/common/estate_privileges/GSG_estate.txt（原在清单第 1 类）农民特权
          征召 −0.25→−0.35、非城市人口增长 0.002→0.003
      说明：以上是自用平衡，不是上游修复；overlay 因此从 41 涨到 52。作者更新这些文件时，
      按 changelist 重放数值即可，门控与机制写法未动。

  15. 【2026-11-26 城镇特权微调】1 个数值覆盖文件（同上，只调数值、不改门控）：
        in_game/common/town_rights/GSG_right.txt
            提举市舶司 海上存在 0.20→0.15、新增 市民权力 +0.25
            提举常平司 人口晋升 0.50→0.25、新增 农民自由 −0.05
            提举三司   本地王权 1→0.5、新增 贵族权力 +0.25
      口径：三条同价（20 政治影响力/条）、GSG 专属、巨城可同时叠 3 条，且原版一无负面；
            故把三个越出原版同类上限的数值收回（海上存在上限 0.15 / 人口晋升上限 0.25 /
            本地王权上限 0.5），并各给一个轻微负面。overlay 因此从 52 涨到 53；
            逐条见 .agents\docs\aosong-balance-changelist.md §5.5。

  16. 【2026-11-26 全量复查定案】4 个文件 / 5 处（只调数值、不改门控）：
        in_game/common/government_reforms/GSG_reforms.txt   枢密院 补员速度 1→0.25
        main_menu/common/static_modifiers/GSG_modifiers.txt（新增覆盖）
            宁海宝钻 本地宝石产出 4→2；北海丛林 本地木材产出 1→0.5
        in_game/common/laws/GSG_laws.txt                    周饶殖民·辟疆拓土 特许殖民地花费 −0.5→−0.3
        in_game/common/bureaucracies/GSG_bureaucracies.txt  按察使司 欠维护 银行利率 0.1→0.05
      口径：改后 5 个值全部落在原版同键区间内（0.25 / 2 / 0.5 / −0.3 / 0.05）；
            overlay 因此从 53 涨到 54。逐条见 .agents\docs\aosong-balance-changelist.md §5.6。

  17. 【2026-11-26 延揽遗民改真转移 + 按容量分置】2 个文件（1 改写 + 1 新增 loc 覆盖）：
        in_game/common/generic_actions/aosong_rtr_actions.txt
            抽取侧：只抽贵族 5% → 商贾 10% / 士人 5% / 农户 0.2% / 士族 3%
            安置侧：删「首都凭空 +1000 贵族」，改为按地点容量分置到我国城镇：
                    每座城镇 市民 0.04、教士 0.02、农户 0.012、士族 0.004，
                    首都四倍（location_ranks 的 local_*_desired_pop 恰为 4:1：
                    贵族 0.20/0.05、市民 4.0/1.0、教士 0.40/0.10）
        main_menu/localization/simp_chinese/AOSONG_rtr_l_simp_chinese.yml（新增覆盖，
            仅改 aosong_yanlan_effect_tt 与 WE_PERFORM_..._ACTION_DESC 两条文案）
      口径：贵族每人口 power_per_pop = 25、农民 0.025（贵 1000 倍），所以「+1000 贵族」
            等于把全国农民阶层的政治力量复制一份给贵族，会顶穿方向书 §4.7
            「贵族权力落在教士与市民之间」的验收线；且贵族容量按地点等级定死
            （巨城 200 / 城 50 / 镇 25），澳宋 358 名贵族全挤在首都 maung（已超 179%），
            九座城市却各空着 50 名容量。故改为按等级容量分置、并调成分。
            overlay 因此从 54 涨到 55。逐条见 .agents\docs\aosong-balance-changelist.md §5.7。

  18. 【2026-11-26 已移除：提举常平司自动移民】
        该功能（官僚「提举常平司」+ 维护拉条驱动的 add_migration 流）在最终交付版中**整套删除**，
        原因是用户定案：不再保留任何「自他国抽取人口」的机制。已删除的内容：
          in_game/common/bureaucracies/GSG_bureaucracies.txt 里的 tijuchangping_bureaucracy 块
          in_game/common/prices/AOSONG_yimin_prices.txt（800 金启用费）
          in_game/common/script_values/AOSONG_yimin_values.txt
          in_game/common/scripted_effects/AOSONG_yimin_effects.txt
          in_game/common/auto_modifiers/AOSONG_yimin.txt（曾给 GSG +1 官僚槽）
          main_menu/common/modifier_type_definitions/AOSONG_yimin_modifiers.txt
          main_menu/common/modifier_icons/AOSONG_yimin_icons.txt
          on_action/AOSONG_nandu.txt 的 aosong_yimin_pulse
          以及上述文件的全部本地化键（机构名/描述、启用费、两个 MODIFIER_TYPE、AUTO_MODIFIER_NAME）
        保留说明：大宋回到作者原版的 2 个官僚槽（中书门下 + 枢密院），不再有第三个。

  19. 【2026-11-26 招抚流亡 / 延揽遗民 两个行动改版】2 新增 + 1 改写 + 2 覆写（overlay 61 → 64）：
        main_menu/common/static_modifiers/AOSONG_zhaofu.txt               （新增）
              两个国家修正：aosong_zhaofu_refugee_boom（global_population_growth = 0.01）
              与 aosong_zhaofu_refugee_drain（= -0.002；2026-11-27 已改为中原地块修正，见第 32 条）。该键是【年化】增长率，0.01 = 每年 +1%；
              原版同键单处最大 0.02（main_menu\common\static_modifiers\country.txt）。
              时效不写在修正里，由调用侧的 add_country_modifier { years = 1 } 控制。
        main_menu/localization/simp_chinese/AOSONG_nandu_l_simp_chinese.yml（覆写作者版）
              原文「国中未大定则不可行，且用之有数」已不成立，改写说明并更新 _times_tt。
        main_menu/localization/simp_chinese/AOSONG_144_fix_l_simp_chinese.yml（追加）
              两个新修正的 STATIC_MODIFIER_NAME/DESC。
        in_game/common/generic_actions/aosong_nandu_actions.txt            （覆写作者版）
              「招抚流亡」三处改动：
                1) 去掉「一局 5 次」上限（连国家变量 aosong_zhaofu_used 的计数逻辑一起删）
                2) 稳定度门槛 95 → 60（`stability >= 60`）
                3) 取消「首都 +5,000 农民」，改为给本国挂一年 global_population_growth +1%；
                   并删掉原有的 +2.5 稳定度（取消次数上限后它会变成可反复踩的稳定度补给钮）；
                   同时给天朝（international_organization:middle_kingdom，注意不是南天朝
                   southern_middle_kingdom）头衔持有者挂一年 −0.2%，若天朝领袖就是本国则跳过，
                   免得 +1/−1 自我对冲。价格与 3 年冷却不变。
        in_game/common/generic_actions/aosong_rtr_actions.txt               （改写）
「延揽遗民」按作者原版保留，**只改一处给人口径**：
      作者原版是「首都凭空 +1,000 贵族」（`add_pop` nobles `size = 1`）。贵族力量密度 25/人，
      1,000 贵族 = +25 力量，等于把全国农民的力量原样复制给贵族，直接把贵族推成第一阶层。
      现改为把同一千人**按比例分给上层三阶级**：市民 780（0.78）＞ 教士 190（0.19）＞ 贵族 30（0.03）。
      比例取自中国省城的上层存量（约 6,012 / 191 / 24 千，见 tools\_staging\upper_probe.py）。
      其余（抽取目标省贵族 5%、价格 80 金、5 年冷却、正统/稳定/贵族满意度/好感惩罚）一律作者原版。

  20. 【2026-11-26 平衡复审 B9】3 新增覆盖 + 2 改写（overlay 64 → 67）：
        in_game/common/generic_actions/aosong_tuozhi_actions.txt         （覆写作者版）
              拓殖 `aosong_tuozhi`：change_development 5 → 2；新增 5 年全局冷却
              筑城 `aosong_zhucheng`：change_development 5 → 2；新增 5 年全局冷却
        in_game/common/prices/aosong_tuozhi.txt                           （覆写）
              拓殖价格 100 → 150 金
        in_game/common/prices/aosong_rtr.txt                              （覆写）
              招纳流民价格 60 → 150 金
        in_game/common/generic_actions/aosong_rtr_actions.txt             （改写）
              招纳流民：add_pop 移出 every_location_in_province，改为**每省合计封顶 3,000 人**。
              原写法是每地块各 +3/2/1 千人，奖励随地块数线性放大而价格固定（一口价买 N 份）。
              抽取侧仍按各地块繁荣度分档（−25%/−15%/−10%，按存量自限）。
        in_game/common/unit_types/GSGunit.txt                             （改写）
              游骑 6 代 + 神臂弩士 2 代 + 火绳起铳手 4 代，共 12 个单位补
              `build_time_modifier = 0.25`（与重骑兵线同样的偿还方式：同价更强 → 加价更强）；
              突火枪手 / 火门铳手不动（它们本来就有参战速度代价）。
        判定依据：.agents\docs\aosong-balance-review-costaware-2026-11-26.md
        用户明确不改的：六律成员块、天命权威月入、南洋贸易的主导者、
        以及海军（`unit_types` 的 movement_speed/cannons 在 copy_from 上是**增量**，
        实算 10/14/15/18/19/22 与 8/12/20/22/30/35，本就正常）。

  21. 【2026-11-26 最终交付 v1.9】
        相对 v1.8 的实质变化：
          · 平衡复审 B9 落地（第 20 条）：拓殖/立镇发展 5→2、拓殖 5 年冷却 + 150 金、
            招纳流民每省封顶 3 千 + 150 金、12 个兵种补 build_time_modifier 0.25
          · 招抚流亡改版（第 19 条）：改为一年期人口增长 buff（本国 +1% / 天朝 −0.2%），
            去掉 +5,000 农民、+2.5 稳定度与一局 5 次上限，门槛降到稳定度 ≥ 60
          · 延揽遗民只改给人口径（第 19 条）
          · 提举常平司整套移除（第 18 条），大宋回到作者原版 2 个官僚槽
          · 测试脚手架全部剥离（迁移量放大 ×20、4 个探针变量、bootstrap 脉冲、开局白送机构）
        校验：278 文件（overlay 59）／不变式全过／audit_dist 19 包 OK／verify_delivery ALL MATCH／
              check.py fast 3/3／实机 --tag final_v19 597 非空行，与改前差集无澳宋自身报错。
        版本：.metadata 1.8 → 1.9；包名 崖山之后澳宋传_1.4.9_v1.9.zip。

  22. 【2026-11-26 延揽遗民 总量 1,000 → 3,000】
         只改首都 add_pop 的三档 size：市民 0.78 → 2.34、教士 0.19 → 0.57、贵族 0.03 → 0.09；
         比例 0.78 / 0.19 / 0.03 不动（用户定案）。overlay 文件数不变（67）。
         依据首都大梁实测：上层 10,661 人（市民 6,549 / 教士 2,553 / 贵族 1,559），
         3,000 = 首都上层 +28.1%，贵族 90 = 首都贵族 +5.8%
         （对照：作者原版 1,000 纯贵族 = 首都贵族 +64%、全国贵族翻倍）。
         文案同步：aosong_yanlan_effect_tt、WE_PERFORM_aosong_yanlan_yimin_ACTION_DESC。
         版本：.metadata 1.9 → 1.9.1；包名 崖山之后澳宋传_1.4.9_v1.9.1.zip。

  23. 【2026-11-26 休养生息特权：以兵源换粮产】
         文件：overlay\in_game\common\estate_privileges\GSG_estate.txt（`peasants_GSG`，显示名「休养生息」）
         改前 → 改后：
           · peasants_estate_levy_size         −0.35 → **−0.50**（农民征召规模再削 15 个百分点）
           · global_monthly_food_modifier       0.10 → **0.20**（粮食产出翻倍）
           · nobles_estate_target_satisfaction   无 → **−0.03**
           · clergy_estate_target_satisfaction   无 → **−0.03**
         未动：rural_migration_attraction 0.1、global_food_capacity_modifier 0.25、
               global_peasants_estate_power 0.25、peasants_estate_target_satisfaction（中等特权目标值）。
         代价口径：农民得粮得权（满意度走中等特权值），贵族、教士各让 3 个点目标满意度，
         国家拿兵源换粮产 —— 一旦开战需先撤销此特权，否则农民征召腰斩。

  24. 【2026-11-27 移除「首都自动灌 100% 思潮」，改为澳宋抢发源】
        删除（底本里有，本包不再带；生成器 DELETE 清单会在 overlay 之后从 src 移除）：
          in_game/events/AOSONG_institutions.txt                15 个追赶事件
          in_game/common/on_action/AOSONG_institutions.txt      monthly_country_pulse 挂钩
          main_menu/localization/simp_chinese/AOSONG_institutions_l_simp_chinese.yml
                                                                45 键（15 事件 × 3）
        机制说明：原版思潮「发源」是每月一次全局判定 + 候选地点按
          「pops 总识字率 × 地点等级系数（rural 1 / town 2 / city 3 / megapolis 4）」
          加权抽取；只有一处发源地，抢不到就只能等传播。
        作者底本 in_game/common/scripted_triggers/institution_triggers.txt 已把
          continent = continent:oceania 加进 13 个地理 OR（printing_press /
          levee_en_masse 原版本就无地理限制），故删除事件后澳宋自动进入同一张候选表。
        本包不改该触发器文件；生成器第 9 条不变式盯住「13 处 oceania + 15 个触发器」，
        上游若冲掉会构建失败。
        未动的非地理前置（仍会挡住澳宋）：new_world 需已发现亚速尔/加那利/南马卡罗尼西亚；
          confessionalism 需 dominant_religion = catholic；global_trade 需 banking+new_world
          + 市场中心 + 市场贸易额 > 500；其余需大学/工坊/兵营/炮厂/社会价值等。
        影响：age_2–6 思潮不再由事件白送；澳宋能否拿到，取决于它是否抢到发源地或
          自然传播是否到达。

  25. 【2026-11-27 思潮减速：按文化组分档】新增 1 个 auto_modifier（零原版覆盖）：
        in_game/common/auto_modifiers/AOSONG_institution_brake.txt
        （现行为五档，数值已于 2026-11-28 重设，见第 39 条）
          · 土耳其（turkish_culture）：global_institution_growth_modifier = -0.15
            （单列一档，不再叠「亚洲其余」档）
          · 中东 + 北非（arabian / arabic / iranian / maghrebi / amazigh /
            caucasian 组 + 无文化组的 coptic_culture）：-0.15
          · 亚洲其余（chinese / confucian / japanese / jurchen / mongolian /
            tibetan / tibeto_burman / indian / indo_aryan / dravidian / nepali /
            thai / shan / austroasiatic / austronesian / hmong_mien / steppe /
            tatar / tungusic / turkic / samoyedic / ob_ugric / yukaghir /
            chukotko_kamchatkan 组，且排除土耳其与中东/北非组）：-0.50
          · 撒哈拉以南非洲（22 个非洲文化组 + 无文化组的 nubian /
            funj_culture / tunjur_culture，且排除 maghrebi / amazigh 组）：-0.80
          · 美洲土著（culture 级 is_culture_native_american）：-1.00
          · 宋文化：2026-11-27 起改为「先按亚洲档，完成东方文艺复兴后豁免」
            （豁免变量 aosong_renaissance_exempt，见第 26 条）
        写法：potential_trigger = { culture = { has_culture_group = culture_group:X } }，
              与原版 casus_belli\unify_china.txt:34、advances\region_*.txt 同款。
              一个文化可属多个组（song_culture = chinese_group + confucian_group；
              korean_culture 属 confucian_group），故「亚洲其余」档另加 NOT 中东/
              北非组，防止同一国家叠两层；非洲档同理排除 maghrebi / amazigh 组
              （godala / lamtuna / messufa 三个撒哈拉柏柏尔文化同时属
              west_african_group，不排除会叠成 -1.00）。
        目的：澳宋（首都在 oceania）抢到/接纳的思潮，不会让旧大陆各地立刻跟进；
              五档数值直接改文件里的五个 global_institution_growth_modifier 即可。
        依据：category = country + global_institution_growth_modifier 是原版已有
              组合（auto_modifiers\catholic_church.txt 有 -0.05/-0.10/-0.175 先例），
              原版没有「按国家开关传播」的键，压接收侧是唯一可控口径。

  26. 【2026-11-27 兴复绝学（设计代号「东方文艺复兴」）：南渡危局第二战线】
        （用户定稿：不做独立事件链、不按期弹窗；文教六事直接进「主要行动」，
          玩家依次去点；南渡危局由「只占 30% 领土」变成两条战线并进。）
        新增 6 个 overlay 文件：
          in_game/common/generic_actions/aosong_renaissance_actions.txt  六个面板行动：求遗书 / 复讲学 /
                                                                        观象制器 / 名实有征 / 九译通辞 / 九流化成
          in_game/common/scripted_effects/aosong_renaissance_effects.txt 告成结算 / 18 门种子 / x/6 进度 / 作废
          in_game/common/on_action/AOSONG_renaissance.txt                两个脉冲（面板进度+作废 / 种子）
          main_menu/common/static_modifiers/AOSONG_renaissance.txt       2 个修正（其余 5 条阶段 buff 已合并进 legacy）
          main_menu/localization/simp_chinese/AOSONG_renaissance_l_simp_chinese.yml  26 键
          main_menu/localization/simp_chinese/AOSONG_brake_l_simp_chinese.yml        4 键（减速修正中文名）
        改动 8 个既有文件：
          common/disasters/aosong_nandu.txt                    on_start 先算文教进度；on_end 改判两线皆成
          common/scripted_triggers/aosong_nandu_triggers.txt   新增 aosong_nandu_won；结束判定改为「两线皆成」
          gui/panels/disaster/aosong_nandu.gui                 加第二张卡「文教改革」（x/6）；删 widget 的非法 margin
          common/auto_modifiers/AOSONG_institution_brake.txt   四档宋文化免疫 → has_variable = aosong_renaissance_exempt
          generic_action_ai_lists/aosong_general_actions_list.txt  追加六个行动（否则引擎报 not explicitly listed）
          main_menu/gui/messagetypes/aosong_144_messagetypes.txt   每个行动一块 PERFORM_<id>_ACTION
          main_menu/localization/simp_chinese/zz_aosong_144_msgtype_l_simp_chinese.yml  每行动 5 键
          main_menu/localization/simp_chinese/AOSONG_nandu_l_simp_chinese.yml           文教卡 2 键 + 开场/成败文案改双线
        六事与门槛（2026-11-27 第二版）：
          求遗书（架阁库）→ 复讲学（国子监）→ 观象制器（司天监）→ 名实有征（博古院）
          → 九译通辞（四方馆）→ 九流化成（须晚于文艺复兴时代开始，1342.1.1 之后）；
          · 文线**不再有版图门槛**，与扩土各走各的；
          · 每一步都**必须在国都建成对应馆**，没有馆就点不动（不再有重金保底）；
          · 代价改为稳定度/正统性/阶层满意度为主：正统 −5×3、稳定 −2.5×4、
            教士 −0.10×2、市民 −0.05×1，金币只保留行动本身的君权 5。
        两线收束：九流化成落 completed 后，灾难结束判定（30% + completed）成立，次月弹「南疆底定」；
                  到 1437 年发现时代仍未两全 → 灾难以「纲纪不振」收场，脉冲自动作废文教进度。
        告成：首都三门思潮各 100%（文艺复兴/银行/职业军队）→ completed/exempt → 奖励与全宋文化豁免 →
              清中间变量；此后凡有思潮发源，国都每月 +0.5（约 16.7 年满门）。
        科技主干不动：活字 0.2/0.2、格致院科研 0.10、架阁库/司天监思潮增长各 0.05 全部原值；
                      链只给甜品（传统 +0.10、影响力 +0.15、科研 +0.10、同化 +0.10、识字 +0.01/月、上限 +10）。

  27. 【2026-11-27 开局人口重排 + 城镇降级】1 个生成器函数 + 2 个 overlay 文件：
         main_menu/setup/1337/07b_aosong_cities_and_buildings.txt    覆写
               除首都 maung（megalopolis）外，9 座城 rank city → town；
               4 个港城（larrakia / yolngu / koko_bera / nimanburu）改用
               aosong_town_port，其余 5 镇（warwa / kadjerong / mangarayi /
               mara / anguthimri）保持 korea_town
         in_game/common/town_setups/aosong_town_port.txt             新增
               copy_from = korea_town（镇级 13 栋）+ wharf = 1
               （town_setups 的 copy_from 是「基础模板 + 增量」，wharf 本身
               town = yes，故镇级也能保港）；避免 town 等级挂 korean_city_port
               的 27 栋城级建筑
         tools/build_aosong_144.py                                   改写
               新增 POP_PLAN 表 + retune_pops()：总量锁 1,014.460 千人。
               首都 60.000×(1±5%) = 57.221、9 集镇各 30.000×(1±5%) = 28.760–31.358，
               用固定种子 random.Random(20261127) 抽样（重跑生成器结果不变）；
               其余 690.444 按 RGO 拆两半：
                 · A 组 rice/wheat/livestock 共 16 地，按粮食产出 10/8/8 逐地加权，合计 50%
                 · B 组其余 53 地，粮食 RGO 用 food 值、非粮食用 default_market_price
                   逐地加权，合计 50%（木材 1.5 / 黏土 0.5 → 0.945 千人；
                   金 8 / 银 6 → 15.126 / 11.345 千人）
               只改 define_pop 的 size，阶层、文化、宗教原样保留；
               首都三阶上层（贵族 0.358 / 教士 0.996 / 市民 1.888）不动，差额由农民吸收。
         口径：重排前 79 地合计 1,014.460（农民 99.57%）；重排后首都 57.221、
               集镇 28.760–31.358、乡村 0.954–23.974，总量不变。乡村仍按 RGO
               精确比例，同类 RGO 数值相同；生成器不变式新增 79 个块逐块合计、
               全国总量、集镇落 30±5%、首都落 60±5% 四条断言。
         数值来源：粮食产出值取自 in_game\common\goods\03_food.txt 的 food =
               （游戏内 RGO 面板同值：稻米 10 / 小麦 8 / 牲畜 8 / 杂谷 5 / 豆类 5 /
               鱼类 5 / 水果 4 / 野味 3.5 / 蜂蜜 2.5 / 羊毛 3 / 马匹 2），
               非粮食用 00_raw_materials.txt 的 default_market_price。

 28. 【2026-11-27 澳洲稻米改造】1 个生成器函数（无新 overlay 文件）：
         tools/build_aosong_144.py 新增 RICE_CONVERT 表 + retune_rgo()
               其余澳洲 9 块 wheat/millet → rice：
                 umpila / kuukuyani / wargamaygan / nyawaygi / badtjala /
                 bindal / dainggatti（7 块热带/亚热带雨林小麦）
                 murrumgama / guramal（2 块亚热带/海洋性杂谷）
         口径：只算「其余澳洲」56 块三类粮食（不含澳宋 79 地）。
               改前 rice 10 / wheat 29 / millet 17 = 17.9%；
               改后 rice 19 / wheat 22 / millet 15 = 33.9%（≥1/3）。
               澳宋 79 地的 RGO 与人口表不动。
         选点原则：水热优先（jungle/forest + tropical/subtropical/oceanic），
               避开 arid / cold_arid 的沙漠杂谷；让稻区从新几内亚经昆士兰
               向东南连成带。候选与备选见 tools\_staging\aosong_rice_plan.md。
         实现：只改 in_game\map_data\location_templates.txt 单行块里的
               raw_material，不动地形/气候/pop；生成器不变式加「9 块改后为 rice」。
29. 【2026-11-27 热修 v2.1.1：06_pops 的 BOM 事故】
         现象：v2.1.0 实机开局全球所有地点只有 1 个农民 pop；error.log 报
             `Unexpected token: ﻿locations, near line: 6` in
             setup/1337/06_pops.txt，整份人口文件被引擎丢弃。
         根因：生成器的 retune_pops() 用 utf-8-sig 写回，给
             main_menu\setup\1337\06_pops.txt 加了 UTF-8 BOM；setup 层引擎
             文件必须无 BOM。setup\templates\expl_GSG.txt 也带 BOM（作者底本），
             一并剥离。
         修法：retune_pops() 改 utf-8 写；normalize() 对 main_menu\setup 下
             所有 .txt 强制剥 BOM（本次剥 1 个）；生成器新增「setup 无 BOM」
             不变式（13 条）。
         验证：重建后 06_pops.txt 首字节 = `locations`（6C 6F 63 61 74…），
             error.log 无 Unexpected token；生成器不变式全过。
30. 【2026-11-27 南渡危机文案风格统一】2 个 loc 文件（1 改写 + 1 新增覆盖）：
         main_menu/localization/simp_chinese/AOSONG_nandu_l_simp_chinese.yml
               21 键：灾难描述、事件 .1–.3、拓殖/立镇/招抚/整饬/安抚、结束条件、面板、奖励、文教卡
         main_menu/localization/simp_chinese/AOSONG_nandu_events_l_simp_chinese.yml（新增覆盖）
               46 键：事件 .10–.14（风波）、.20–.25（里程碑）、南洋十二国开国 .1–.12
         口径：原文言改为现代书面中文（事件标题保留四字短语），机制、数字、条件与
               [ ] / $ $ / @ 占位符全部不变；67 键逐一校验占位符集合一致；
               BOM + LF 保留。overlay 72 → 73（覆盖件 58 + 新增件 15）。
31. 【2026-11-27 南天朝行动自动化回退】1 个覆盖文件（只改调度字段，不改机制与数值）：
         in_game/common/generic_actions/aosong_nan_tianchao.txt
               五个组织行动（颁敕 / 开科取士 / 整饬铨选 / 加强六部 / 免除朝贡）
               底本写的是 automation_tick = monthly + automation_tick_frequency = 3
               + player_automated_category = diplomacy；原版天朝同名行动一律
               automation_tick = never + frequency 12，且无 player_automated_category。
         风险：这几条的价格是「正统 20 + 稳定 10」「稳定 50」「稳定 20」，
               玩家一旦开启外交自动化，这些行动会被反复自动执行，等于自动烧稳定与正统。
         修法：五个行动一律回退 never / 12，删除 player_automated_category；
               ai_tick / ai_tick_frequency 未动，AI 行为不变。
32. 【2026-11-27 招抚流亡改版】5 个覆盖件 + 1 个新增件 + 2 个本地化：
         in_game/common/generic_actions/aosong_nandu_actions.txt（覆写）
               去掉「稳定度 ≥ 60」门槛（allow 置空）；价改 5 稳定度 + 5 正统；
               冷却 3 → 5 年；效果翻倍（见下）。仍无次数限制。
         in_game/common/prices/aosong_nandu.txt（新增覆盖，底本里已有）
               新增 aosong_zhaofu_price = { stability = 5 legitimacy = 5 }；
               其余南渡行动继续用原 aosong_nandu_action_price（君权 5）。
         main_menu/common/static_modifiers/AOSONG_zhaofu.txt（覆写）
               refugee_boom 0.01 → 0.02（每年 +1% → +2%）
               失民侧由「国家修正 refugee_drain（-0.004）」改为「地块修正
               zhongyuan_drain = { category = location; local_population_growth = -0.004 }」，
               挂到 region:north_china_region 的全部可拥有地块（9 分区 558 地块）。
         main_menu/localization/simp_chinese/AOSONG_nandu_l_simp_chinese.yml（覆写）
               desc 去掉门槛说明、补「每次耗费 5 稳定度与 5 正统」；
               times_tt 冷却 3 → 5 年；新增价目名 aosong_zhaofu_price
         main_menu/localization/simp_chinese/AOSONG_144_fix_l_simp_chinese.yml（覆写）
               修正名/说明改为 STATIC_MODIFIER_*_aosong_zhaofu_zhongyuan_drain；
               补 MODIFIER_TYPE_NAME/DESC_aosong_zhaofu_price_cost_modifier
         main_menu/common/modifier_type_definitions/aosong_nan_tianchao.txt（覆写，新增覆盖）
               新增 aosong_zhaofu_price_cost_modifier —— 自建 price 必须注册
               `<price 名>_cost_modifier` 类型，否则 price_database.cpp:121 报
               「Missing modifier type for price」（v213 首测抓到）。
         main_menu/common/modifier_icons/aosong_zhaofu.txt（新增件）
               给该价目类型配图标（court_spending_cost.dds），否则
               modifier_type.cpp:1315 报 Missing Icon（v213 复测抓到）。
         口径：失民不再引用 international_organization:middle_kingdom —— 红巾军局势的
               「王朝更替」结局会在天朝不存在时收场，硬引用 IO 会空转或落到错误国家；
               改为纯地块修正后与头衔解耦。中原取 region:north_china_region
               （河南/河北/山东/山西/北平/大同/燕南/燕北/海右）。overlay 73 → 76
               （覆盖件 58 → 60，新增件 15 → 16）。
顺手删掉的（与 1.4.4 原版逐字节相同，留着只是噪音）：
     in_game/gui/attribute_columns/holy_site.gui
     in_game/gui/panels/organization/common_header.gui
     in_game/gui/select_holy_site.gui
     in_game/common/formable_countries/readme.txt
     main_menu/gfx/interface/icons/international_organizations/variables/celestial_authority.dds

33. 【2026-11-27 v2.1.4：招抚流亡 tooltip 卡顿 + 失民减半】3 个覆盖件（无新增件，overlay 仍 76）：
         in_game/common/generic_actions/aosong_nandu_actions.txt（覆写）
                中原失民那段（558 处 add_location_modifier）整段包进 hidden_effect，
                外层只留一句 custom_tooltip = aosong_zhaofu_zhongyuan_tt。
                原因：写在外层时引擎为每处目标渲染一行「X 获得中原失民」，
                实测 558 行，鼠标一悬停面板即卡死（实机截图 2026-11-27）。
         main_menu/common/static_modifiers/AOSONG_zhaofu.txt（覆写）
                zhongyuan_drain 的 local_population_growth -0.004 → -0.002（−0.4% → −0.2%）；
                refugee_boom 的 global_population_growth = 0.02（本国 +2%）不变。
         main_menu/localization/simp_chinese/AOSONG_nandu_l_simp_chinese.yml（覆写）
                新增 aosong_zhaofu_zhongyuan_tt「中原各地（无论归属）人口增长 −0.2%，持续 1 年。」
         说明：558 处一年期地块修正本身不贵（原版小冰河期给 23 个大区、永久挂
               harsh_winters_modifier，量级高两个数量级；全图 27,285 地点，此处只占 2%），
               卡顿纯粹来自 tooltip 逐条渲染，故只做隐藏、不减少修正数量。

34. 【2026-11-27 v2.1.5：修「兴复绝学」可重复点击】2 个覆盖件（无新增件，overlay 仍 76）：
         in_game/common/scripted_effects/aosong_renaissance_effects.txt（覆写）
                告成结算整段套一层 if = { limit = { NOT = { has_variable =
                aosong_renaissance_completed } } ... }；删除末尾对 s1~s5 的 remove_variable。
                原因：allow 只认 s1~s5，清掉之后「求遗书」重新满足 NOT s1，六步链可无限刷。
                两个奖励修正（glory 永久 / wenyun 20 年）加 mode = replace，防重复叠加。
         in_game/common/generic_actions/aosong_renaissance_actions.txt（覆写）
                六个行动：potential 加 scope:actor = { NOT = { has_variable =
                aosong_renaissance_completed } }（告成后按钮从面板消失）；
                allow 加 custom_tooltip 兜底（aosong_renaissance_not_done_tt
                「文教改革尚未告成」），旧存档里 s1~s5 已被旧版清掉时同样被挡住。
         main_menu/localization/simp_chinese/AOSONG_nandu_l_simp_chinese.yml（覆写）
                新增 aosong_renaissance_not_done_tt。
         现有存档无需重开：completed 已在即全部挡住。

35. 【2026-11-27 v2.1.6：平衡整轮】8 个新增覆盖件 + 6 个既有覆盖件（overlay 76 → 84）：
         识字率：building_types/AOSONG_capital_buildings.txt（国子监全国 0.10→0.01，改首都本地 0.10）、
                 bureaucracies/GSG_bureaucracies.txt（布政使司 0.05→0.02）
         识字上限：advances/AOSONG_religion_sanjiao.txt（三教 3 条 +5→+2）※、religious_aspects/AOSONG_sanjiao.txt（信条 5→2）、
                 laws/02_country_specific.txt（三舍法 5→2）※、static_modifiers/AOSONG_renaissance.txt（复讲学/告成 5→2）
         八港：static_modifiers/GSG_modifiers.txt（商团容量 25/20/15/10→5/4/3/2；建筑位 250/200/150/100→50/40/30/20）
         殖民迁移：laws/GSG_laws.txt（+100%→+50%）
         繁荣/升级：static_modifiers/AOSONG_ocean_modifiers.txt（远航 0.002→0.001）※、格物信条去 +0.1 升级
         王权（mod 新增 23 条全部下调）：advances/country_GSG.txt、government_reforms/GSG_reforms.txt、
                 government_reforms/aosong_hunyi_quxia.txt※、bureaucracies/GSG_bureaucracies.txt、
                 building_types/AOSONG_capital_buildings.txt、building_types/zGSG_buildings.txt※、
                 laws/02_country_specific.txt、laws/02_distribution_of_power.txt※、laws/AOSONG_zhangcheng.txt※、
                 laws/GSG_laws.txt、religious_aspects/AOSONG_sanjiao.txt、
                 international_organization_payments/aosong_nan_tribute.txt※、town_rights/GSG_right.txt
         ※ = 本轮新增的 8 个 overlay 覆盖件：三教革新、02_country_specific（三舍法）、AOSONG_ocean_modifiers、
           混一区夏、zGSG_buildings、02_distribution_of_power、AOSONG_zhangcheng、aosong_nan_tribute
         依据：八港商团容量原版最高 5、免费建筑位原版大都市 200；识字月增长原版 0.01~0.03；
               王权按「mod 新增条目」逐条下调 38%~48%。

四、已知限制（都是引擎提示，无功能影响）
  1. 13 条科技链跨代提示：作者的自定义科技是跨代递进的，1.4.4 要求前提同代；
     未改动（改 requires 会动玩法），若实战发现科技不可研请反馈。
  2. 4 条「变量设了没用」提示：作者的四个羁縻记号只在地名界面、
     事件文案与 GUI 里取用，而引擎明确说「loc 与 GUI 里的使用不计入统计」。
  3. 5 条「Country tag 与 Province/Area 同名」、8 条国家配色与原版相同、
     1 条「GSG 与 CSO 同为宋」：原 mod 有意让国名/配色沿用原版。
  4. 15 条数据库静态尺寸（新增 19 建筑 / 28 兵种 / 12 信条等所致）、loc 哈希撞车 0 条：
     引擎预分配容量与实际条目数的优化提示，无功能影响。
  5. 作者自述其 1.4.4 版仍余 111 组报错（多为自建外交互动无 accept 块等设计提示）。
  6. 1.4.9 单独加载实测（2026-11-26，只启用本包）：error.log 379 行 / 301 组，其中
     advance_definition 跨时代科技 13 条、aosong_jimi_* 变量未用 4 条、
     GSG/CSO 国名同名 1 条，**无任何解析级错误**（无 Unexpected token /
     Unknown effect / Unknown trigger）；其余多为原版 1.4.9 新缺译
     （本包未装 official_cnfix 时的正常现象，全套加载时由 3.2 补齐）。

五、安装
  解压到「我的文档\Paradox Interactive\Europa Universalis V\mod\」下，
  启动器里启用「崖山之后——澳宋传 自用版」即可；与工坊原版不要同时启用。
  本包体积大，**不常驻播放集**：平时不勾选，想玩澳宋时再在启动器里加入/启用
  （播放集里的其余 14 条常驻 mod 是独立的，不需要同时启用）。

36. 【2026-11-27 v2.1.7：体检整轮】overlay 84 → 89（新增 5 个覆盖件）：
    新增覆盖件（5 个，首次进 overlay）：laws/sects.txt（两条宗门识字上限改给贵族/教士）、
                international_organizations/southern_middle_kingdom.txt（文化容量 50→25）、
                international_organization_special_statuses/aosong_nan_governor.txt（内阁 0.1→0.05）、
                main_menu/common/static_modifiers/AOSONG_nan_tianchao.txt（内阁 0.15→0.06）、
                main_menu/common/static_modifiers/AOSONG_religion.txt（内阁 0.1→0.05）。
    既有覆盖件同步改值：government_reforms/GSG_reforms.txt（恢复两条结构性改革槽、王权/内阁下调）、
                advances/country_GSG.txt、laws/02_country_specific.txt、laws/02_distribution_of_power.txt、
                laws/20_nan_tianchao.txt、laws/AOSONG_zhangcheng.txt、laws/GSG_laws.txt、
                bureaucracies/GSG_bureaucracies.txt、government_reforms/aosong_hunyi_quxia.txt、
                building_types/AOSONG_capital_buildings.txt、religious_aspects/AOSONG_sanjiao.txt、
                static_modifiers/AOSONG_events.txt、AOSONG_ocean_modifiers.txt、AOSONG_renaissance.txt。
    内容改动：识字上限改按阶级发放（活字印刷 5 + 兴复绝学 5 全员；其余各 5 只加上层）；
              mod 全国识字增速归零（global_monthly_literacy 新增量 0）；
              首都建筑 8 处按原版同级封顶；文艺复兴六条阶段 buff 合并为「兴复绝学」；
              王权/内阁效率/文化容量/属国忠诚按实测下调；
              逻辑修复：开科双人、远航变量卡死、拓殖跨省、里程碑 tooltip、国子监隐门槛、
              on_action 兜底、红巾军闸门口径。

37. 【2026-11-28 v2.1.8：按用户定值上调】overlay 仍 89 件，src 278 → 277 文件：
    ① 按用户给定值上调 27 处：首都建筑 7（枢密院府人力 +5%、政事堂/六部衙署内阁效率 0.05、
       水师府海军传统 0.10、市舶司贸易优势 +10%、博古院文化传统 +10%、四方馆外交官 0.2）、
       王室力量 7（六部尚书督理与二府三司 0.1、章程/新酒党/正制/混一区夏 0.05、中书门下省 0.10）、
       内阁效率 12（南天朝敕令 0.1、国制与六部 0.15、其余 7 条各 0.1）、
       文化容量 1（南天朝宗主修正 50）、属国忠诚 2（中央集权 10、接受自治 25）。
    ② 新增 DELETE：in_game/common/building_types/foreign_buildings.txt ——
       作者该文件与原版仅差 3 个数字（贸易站 0.6→0.3、海外商埠 0.3→0.1、贸易站纸张 0.03→0.1）、
       零自建内容，判定为旧版原版底本；移除后由原版文件生效，数值恢复 1.4.9 原值。

38. 【2026-11-28 v2.1.9：六项单体改动】overlay 仍 89 内容件，src 277 文件：
    ① building_types/zGSG_buildings.txt：卫所改为加强版执达署（控制 +0.20 / 贵族 +1.00 /
       农民自主 -0.10 与原版持平，另加人力 +5、本地叛乱 -5%；补 expensive；维护武器 0.25→0.35）；
       县衙改为贵族权力 +0.40 / 控制 +0.10，删去全球阶层满意度项。
    ② advances/country_GSG.txt：南洋贸易的主导者 贸易容量 0.15→0.20、贸易收入 0.30→0.15、
       贸易范围 0.25→0.30；格致院 global_burghers_max_literacy 5 → global_max_literacy 5。
    ③ laws/GSG_laws.txt：tansuo（穷极四海）exploration_mission_speed_modifier 1 → 0.5。
    ④ disasters/aosong_nandu.txt：modifier 增 colonial_migration_size_modifier = 0.5，
       南渡危机存续期间生效。

39. 【2026-11-28 v2.1.10 思潮减速重设五档（用户定值）】1 个既有覆盖件，overlay 仍 90 内容件：
     in_game/common/auto_modifiers/AOSONG_institution_brake.txt
       土耳其        -0.15（未点名，维持原档）
       北非 + 中东   -0.25 → -0.15（2026-11-28 追加「都统一减15」，见第 40 条）
       亚洲          -0.50 → -0.65
       非洲（新增）         -0.80
       美洲土著      -0.80 → -1.00（彻底停滞）
     非洲档 = 22 个非洲文化组（west_african / atlantic / kru / kwa / volta_niger /
       bantu / central_african / nilotic / nilosahelian / cushitic / ethiopian /
       khoisan / east_african_coast / east_african_nomad / great_lakes_kingdoms /
       nguni / sotho_tswana / shona / kongo / luba / chokwe / malagasy）
       + 3 个无文化组的非洲文化（nubian / funj_culture / tunjur_culture，苏丹一带），
       并排除 maghrebi / amazigh 组 —— godala / lamtuna / messufa 三个撒哈拉柏柏尔
       文化同时属 amazigh + maghrebi + west_african，不排除会与北非档叠成 -1.00。
     北非档补 coptic_culture（无文化组，按埃及归北非）。
     依据：culture_groups\00_culture_groups.txt 全 100 组逐一核对；
           culture 名取自 cultures\horn_of_africa.txt / egypt.txt；
           构建不变式同步为「五档豁免接线 = 5」并新增五档数值断言。
     引擎限制：modifier_type_definitions 只有 institution_growth /
       local_institution_growth_modifier / global_institution_growth_modifier /
       promote_institution_chance 四个键，均作用于该国/该地全部思潮，
       无法只豁免某一门（唯贤主义） —— 待用户选定补偿方案。
40. 【2026-11-28 v2.1.10 中东北非统一 −15% + 唯贤主义渗入欧洲】2 个覆盖件 + 1 个新增件 + 1 条 loc：
     in_game/common/auto_modifiers/AOSONG_institution_brake.txt
           北非 + 中东 -0.20 → -0.15（用户「中东和北非都统一减15」）；
           与土耳其 -0.15 同值，仍保留独立块，日后单调土耳其不必动中东/北非。
     in_game/common/on_action/AOSONG_meritocracy_europe.txt（新增件）
           monthly_country_pulse 追加 aosong_meritocracy_europe_pulse：
             · 宗教改革时代（age_4_reformation，1537）**起**，不限该时代，
               age_5_absolutism / age_6_revolutions 继续；
             · 欧洲（continent = europe）的 city / megalopolis 地点
               每月 +3 唯贤主义进度（= 进度条的 3%），满 100 即停；
             · 前置 institution:meritocracy = { has_spawned = yes }。
           速率口径：+3/月（用户 2026-11-28 定）= 每年 36 点，约 34 个月由 0 到 100；
           对照澳宋首都种子 +0.5/月，欧洲这条明显更快，调慢只改那一处 value；
           接纳口径见官方概念 game_concepts_l_simp_chinese.yml:893 ——
           需足够人口住在「已完全传播（100）」的地点，故 1537 起约 34 个月
           （≈1540）欧洲城市陆续满格，此后才具备接纳条件，不会一进时代白送。
           为什么用脚本：引擎无「按单个思潮」增速修正（四个键全是该国/该地
           所有思潮），只能逐地点 change_institution_progress。
     main_menu/localization/simp_chinese/AOSONG_brake_l_simp_chinese.yml
           补 AUTO_MODIFIER_NAME_aosong_institution_brake_africa（第 39 条遗漏；
           缺键会让 UI 回落成英文占位名）。
     构建不变式：五档数值断言改为 [-0.15,-0.15,-0.65,-0.80,-1.00]；
           新增三条：每个减速档必须有 AUTO_MODIFIER_NAME 显示名、
           唯贤主义脉冲速率单处 3/月、三个时代闸门各 2 份且含「满 100 即停」。
41. 【2026-11-28 v2.1.11 贸易范围两位数化 + 亚洲减速回调】2 个覆盖件（共 3 处数值）：
     in_game/common/advances/country_GSG.txt
           waijiaodejiaoxun_advance（外交的教训）：trade_range_modifier 0.50 → 0.20
             （外交范围 0.20 未动 —— 用户只点名贸易范围）；
           nanyangmaoyidezhudaozhe_advance（南洋贸易的主导者）：删去 trade_income = 0.15，
             其余不动（海上商人力量 0.25 / 贸易范围 0.30 / 商人容量 0.20 / 海上贸易效率 0.15）。
     in_game/common/government_reforms/GSG_reforms.txt
           haiwaitianzi（海外天子）：trade_range_modifier 0.2 → 0.1
             （海上商人力量 0.2 / 海军范围 0.2 / 港口距离 −5、−0.2 / 沿海城镇港口适宜 +0.2 均未动）。
     in_game/common/auto_modifiers/AOSONG_institution_brake.txt
           亚洲档 -0.65 → -0.50（回调，第 39/40 条定了 -0.65 之后用户改口）；
           其余四档不变：土耳其 -0.15 / 北非中东 -0.15 / 非洲 -0.80 / 美洲土著 -1.00。
     构建不变式：五档数值断言改为 [-0.15,-0.15,-0.50,-0.80,-1.00]。

42. 【2026-11-28 v2.1.12 新增局势「人定胜天」（澳洲原产改造）】13 个新增件 + 2 个既有覆盖件
    （overlay 101 内容件 = 覆盖件 72 + 新增件 29）：
     新增件（首次进 overlay）：
     in_game/common/situations/aosong_tianren.txt
           局势本体：can_start 恒假（照 DLC 黄金世纪写法，只能由南渡事件 activate）、
           can_end 恒假、visible 读国家变量 aosong_tianren_unlocked、
           澳洲 region 着色 + 图例；计数变量 aosong_tianren_count 挂在局势身上
           （面板表头读它）。无 on_monthly —— 三档里程碑已按用户要求整套删除。
     in_game/common/generic_actions/aosong_tianren_actions.txt
           改天换地：局势 → 原产 → 大区 → 地块 四段 select_trigger；
           大区锁死 region:australia_region；换地后效与
           原版 columbian_exchange.txt:361-372 逐字一致（繁荣 prosperity_weak_penalty、
           最大 RGO 劳力 −1、change_raw_material）。
     in_game/common/prices/aosong_tianren_prices.txt
           150 金 + 5 威望（1 年冷却写在行动 cooldown 块里）。
     in_game/common/scripted_triggers/aosong_tianren_triggers.txt
           18 种原产白名单（15 种旧大陆农畜 + 丝绸/茶/染料）、18 种矿产黑名单、
           水土 + 劳力判定；丝绸/茶/染料手写水土门（原版 goods 无 location_potential）。
     in_game/events/aosong_tianren.txt
           解锁事件 .1（原 .2/.3/.4 三则里程碑事件已删）。
     in_game/common/scriptable_hints/AOSONG_tianren_hints.txt
           提示卡（hint_aosong_tianren）。
     in_game/common/on_action/AOSONG_tianren.txt
           两条月度脉冲：① 旧档迁移（凭 enabled_aosong_voyages 或
           南天朝领袖国补发解锁变量并起局）；② 局势丢失兜底重开。
     in_game/gui/panels/situation/aosong_tianren.gui
           最小面板 + 表头「已改造地块」计数。
     main_menu/localization/simp_chinese/AOSONG_tianren_l_simp_chinese.yml   23 键。
     main_menu/common/modifier_type_definitions/AOSONG_tianren.txt
           登记 aosong_tianren_price_cost_modifier（自建 price 必须登记，否则
           price_database.cpp:121 报 Missing modifier type —— v2.1.12 实机抓到）。
     main_menu/common/modifier_icons/aosong_tianren.txt
           给上面那条费用修正配图标（沿用原版「宫廷开支」court_spending_cost.dds），
           缺了 modifier_type.cpp:1315 报 Missing Icon —— 同轮实机复测抓到。
     另有两处按实机报错同步修改：
           · 局势不再写 can_end（与 outcome 互斥，situation.cpp:173）；
           · 两条 none_available_msg_key 文案补 @trigger_no! 前缀（interaction_target.cpp:1434）。
     main_menu/gfx/interface/illustrations/situation/aosong_tianren.dds
     main_menu/gfx/interface/icons/situations/aosong_tianren.dds
           （插图与图标复用原版哥伦布大交换素材）
     既有覆盖件（2 个）：
     in_game/events/aosong_nandu.txt
           .2 的 immediate 末尾加：国家变量 aosong_tianren_unlocked +
           activate_situation = situation:aosong_tianren +
           trigger_event_non_silently = aosong_tianren.1。
     in_game/common/generic_action_ai_lists/aosong_general_actions_list.txt
           追加 aosong_tianren_reclaim（否则引擎报 generic_action_ai_list.cpp:90）。
     构建不变式：新增第 14 组（局势 / 行动 / 价目 / 接线 / 文案 / 图集 20 余条），
           另有两条反向断言：局势里出现 on_monthly 或 modifier = aosong_tianren_* 即报错
           （三档里程碑不得回流）。

  v2.1.13（2026-11-28）= 南天朝改造（用户 2026-11-28 定案：纯原版单向 / 天朝威仪 / 附庸 /
  严格 50 年 / 不预设 / 硬错不动 / 改文化改宗教分开 / 旧纳贡奖励直接删）。

  一、朝贡付款改回原版方向（天子出钱）
     新增 international_organization_payments/aosong_nan_stipend.txt「朝贡体系」：
       付款方 = 领袖（天子），收款方 = 非领袖成员；
       uses_maintenance = yes（经济界面维护拉条），min_slider_value = 0；
       拉条 < 50% 每月天朝威仪按缺口下降（最低 -0.2），> 50% 按超额上升（最高 +0.2）；
       总额 = Σ 朝贡国贸易与税收月收入 ×（1 + 贡赋接收修正）× 拉条。
     删除：旧付款 aosong_nan_tribute.txt（朝贡国付天子）整套删（build DELETE 清单）；
       旧付款的成员奖励（王室力量/贸易容量 +20%/正统性/叛乱增长）随之一并消失，不补；
       定贡率行动、nan_tribute_rate 变量、贡率权威项、对应 3 个消息类型与 11 条文案全删。

  二、新律三律（laws/20_nan_tianchao.txt 末尾）
     参战义务 aosong_nan_zhanshou：必须参战（防御/进攻自动，-0.08 威仪/月）、
       义务参战（防御自动 + 进攻自动召唤，-0.05）、可选参战（可召唤，-0.02）、
       不参战（0）；只对天子的战争与组织外敌人生效；天子应援朝贡国的原版行为保留。
     贸易转移 aosong_nan_tongshang：不转移 / 轻度（±4% 容量、±3% 优势，-0.02）/
       中度（±7%、±5%，-0.04）/ 重度（±10%、±8%，-0.07）。
     互攻规则 aosong_nan_mibing：允许互相开战（0）/ 禁止互相开战（-0.04），
       只拦非天子成员之间的宣战。
     三律共用 scripted_effects/AOSONG_nan_law_costs.txt 的落地价（威仪 -10、政府力量 -5、
       金币 2×(1+成员/10)×月贸易税收）。

  三、新行动三件（generic_actions/aosong_nan_tianchao.txt）
     改变文化 aosong_nan_civilize_culture：5 威仪 + 50 金 + 5 威望，5 年冷却，每国一次；
     改变宗教 aosong_nan_civilize_religion：同上，两项各自独立冷却与标记；
     转为附庸 aosong_nan_ennoble_subject：同文化同宗教 + 入会满 50 年，20 威仪 + 150 金 +
       15 威望，10 年冷却；已是属国的升附庸，独立的 make_subject_of。
     50 年钟：on_joined 挂 nan_member_since（50 年到期）+ nan_member_clock；
       离会清；旧档由月度效果补挂，从补挂当月起算。

  四、加入南天朝的收益（non_leader_modifier + monthly_effect）
     global_max_literacy = 5（最大识字率 +5，引擎无即时识字率修正）；
     monthly_legitimacy = 0.05；stability_investment = 0.01；
     首都每月 +1 思潮进度：遍历天子 every_institutions_embraced，
       对每个非领袖成员 capital 执行 change_institution_progress。
     天子本人不领这三条常驻修正。

  五、配套与计数
     消息类型 126 → 132 块；msgtype 文案 532 → 554 键；
     南天朝文案 266 → 320 键（删 19 旧键、补 73 新键）；
     新价目 3 个（改变文化/改变宗教/转为附庸）+ 3 条费用修正 + 图标；
     build 新增第 12 组不变式（律/政策/行动/付款/价目/文案/成员收益/旧键清除）；
     README、metadata（2.1.13）、src 计数在打包时同步。

  v2.1.14（2026-11-28）= 核心收缩 + 南天朝门控修正（用户 2026-11-28 当场指认）

  一、林海（GSF）核心收缩
      main_menu/setup/1337/10b_aosong_countries.txt（覆盖件，整份覆盖作者版）
      从 GSF 的 our_cores_conquered_by_others 里删掉小巽他群岛 5 省共 35 个地点：
        bali_province 5；barat_daya_province 7；flores_province 6；
        sumbawa_province 9；timor_province 8。
      苏拉威西、摩鹿加等其余核心不动。

  二、旧港（GSD）核心收缩
      同一文件：删掉 andaman_province 5、sumatran_islands_province 7、
        riau_islands_province 5，共 17 个地点——这三省不再属于任何澳宋预设国家的核心。
      核过的范围：17 个键在整份 setup 里只出现在 GSD 的核心表，且三行各自恰好等于
      一个完整省份，删整行无误伤。

      该覆盖件与上游底本的差异现在是 8 行删除、0 行新增（5 行小巽他 + 3 行三省）。
      以后上游更新 10b 必须重新 diff 同步，不要只改 src。

  三、南天朝「加强六部」只限天子
      原 allow = { OR = { 是南天朝天子；has_reform = three_departments_system } }，
      而十二国全部 include = "chinese_monarchy"，该模板自带三省六部制改革
      （main_menu/setup/templates/chinese_monarchy.txt 的 reforms 块），
      于是所有藩属都满足条件；再叠加 generic_action_ai_lists 的成员清单，
      藩属 AI 每 20 年施行一次，并向所有成员弹「他国对我施行」消息。
      现改为只判 is_leader_of_international_organization = southern_middle_kingdom，
        删除 southern_middle_kingdom_member_list（两项行动都已只限天子）；
        42 条 ACTION_<行动>_PERFORMED_ON_US 消息的 popup 由 yes 改为 no（log 保留），
        并补齐 42 条 _DESC 正文（「他国施行了「X」。」）。
      计数：messagetypes 顶层块仍 132；msgtype 文案 554 → 596 键。

43. 【2026-11-29 通用属国 ensign（结构模板）+ 南天朝三选旗】7 个 overlay 文件
    （4 个新增 + 3 个改写；overlay 116 内容件，src 300 文件）：
    设计口径（2026-11-29 用户定案）：
      · 只改「没有 TAG 旗定义的动态国家」——自定义附属国 + 通用殖民领；
        历史国家附庸后保留原旗，不叠角标（全 TAG 补丁已撤）。
      · 12 南洋（GSA–GSM）+ 8 个预设殖民领（rc_colonial_name）保留各自龙旗。
      · 属国 ensign 改成「结构模板」：模板固定元素的位置 / 数量 / 层级 / 组合方式，
        具体贴图与配色在各自槽位的素材池里随机（texture = list / colorN = list）。
        旧 A–G 七套（纯色 + 中央单徽记）在结构上就是同一套，已删除——
        它们从未随任何版本发布，无存档兼容问题。
        9 套结构：fly_charge（基线单徽）/ ring_charge（同心圆环）/ pale_charge（竖带）/
        base_badge（下横带 + 圆牌）/ cross_four（右半十字 + 四小徽）/
        ring_twin（圆环双徽）/ bend_charge（斜带）/ shield_badge（盾框）/
        orbit_four（四星环绕）。原稿的 03 satellite_column、07 twin_pale、
        12 frame_stars 三款按用户 2026-11-29 指示删除。同构参考原版英国殖民领 ensign
        （template_colonial_ensign_canton / _badge / _metal / _coa_canton / _cross_*）、
        葡式边框与五点簇、双徽纵列、斜带，见 00_random_countries.txt。
      · 属国角标固定用开局龙旗 GSG_dragon_canton，南天朝换旗后也不变。
      · 换旗入口已于 2026-11-29 当天改成常驻决议，不再放在成立南天朝事件里 ——
        见第 45 条；本节只保留通用属国 ensign 部分。
    文件：
      main_menu/common/flag_definitions/zz_aosong_flags.txt
            （2026-11-29 当天二次改写：三张旗改成三张「旗键列表」，细则见第 45 条）
            REPLACE:GSG —— 开局龙旗 CSO_dragon_0（priority 1）；
            GSG_hh_gold / GSG_hh_white —— 皇汉旗金/白两版，各一张列表、priority 1；
            三条都带 subject_canton = GSG_dragon_canton。
            INJECT:DEFAULT —— 一条 priority 0 的规则：动态国家
              coa = list "aosong_subject_ensign_list"、allow_overlord_canton = yes。
      main_menu/common/coat_of_arms/coat_of_arms/zz_aosong_flags_coa.txt
            GSG_nantianchao / GSG_nantianchao_white（与工坊 CHE_dragon_0 逐字段一致，
            只差 #1 细线与 #4 圆盘两处颜色）、GSG_dragon_canton（黑底金龙角标）。
      main_menu/common/coat_of_arms/coat_of_arms/zz_aosong_templates.txt（改写）
            9 套结构模板 template_aosong_ensign_*；每套末层为 0.25/0.25、0.54 金色
            角标框，其余元素限制在 x >= 0.52（下横带 y >= 0.75），不侵入左上象限。
      main_menu/common/coat_of_arms/template_lists/coa_templates.txt（原版整份 + 追加，65 KB）
            aosong_subject_ensign_list：9 模板加权（60–100），基线单徽刻意压低。
      main_menu/common/coat_of_arms/template_lists/colored_emblem_lists.txt（原版整份 + 追加，299 KB）
            colored_emblem_texture_lists：6 个按槽位分开的贴图池（大徽 / 小徽 /
            圆牌内 / 双徽 / 横带饰物 / 盾形内），只收原版 ce_*.dds 里有轮廓的徽记。
      main_menu/common/coat_of_arms/template_lists/color_lists.txt（原版整份 + 追加，17 KB）
            color_lists：旗面深色池 / 金属池 / 反色墨池（角标金框固定 yellow，不随机）。
            ※ 这三份必须是「原版整份 + 我方追加」，不能只写我方条目的第二份文件（见下方教训）。
    既有覆盖件（2026-11-29 当天的旗三选一改法已被第 45 条取代，此处只留痕迹）：
      in_game/events/aosong_nandu.txt —— 曾把 .2 由 1 个选项改成 3 个（换旗）；
            第 45 条已撤回为 1 个选项，换旗移出本事件。
      main_menu/localization/simp_chinese/AOSONG_nandu_l_simp_chinese.yml —— 曾补 .2.b / .2.c；
            第 45 条已删这两键，并把 .2.desc 末段的「旗章之式也当一并钦定」删掉。
    已撤销：
      · build_aosong_144.py 的 generate_all_tags_canton()（264 TAG / 1,270 定义、
        252 KB）——历史属国不再补 allow_overlord_canton；
      · GSG_nantianchao_canton（红底龙盾圆牌）——属国角标固定用 GSG_dragon_canton，不再做南天朝变体。
    ★ 2026-11-29 实机教训（1.4.9，17 条播放集）：池根键不能写在第二份文件里。
      `colored_emblem_texture_lists` / `color_lists` / `coat_of_arms_template_lists`
      是脚本 map 而不是数据库对象：第二份文件写同名根键会**整体覆盖**原版池，
      引擎不报错，随后在旗章图集生成阶段 EXCEPTION_ACCESS_VIOLATION 崩游戏
      （14:38 / 14:47 两次，均停在本地化载入结束处）。单独装本 mod 不崩（池未被用到）；
      把三份改成「原版整份 + 追加」后 17 条播放集连跑 3 次全绿。
      `INJECT:` 前缀在原版只用于 laws / government_reforms 这类数据库对象，本类未采用。
    实测通过：17 条播放集连跑无崩溃、`error.log` 325 行且无新增错误组；单 mod 跑亦正常，
      `Invalid colored emblem texture` 只剩上游底本自带的 3 个缺失贴图（ce_constellation /
      ce_celestial_body / ce_imperial_dragon），与本轮改动无关。
    仍需玩家眼睛确认：属国旗面随机的观感、南天朝三选旗点击后是否即时换旗、
      角标金框与引擎角标的最终覆盖比例（载入期没有属国，脚本与日志都看不到这几项）。

44. 【2026-11-29 全量审查修复批 v2.1.16】13 个文件（3 个新增覆盖件 + 10 个改写）
    背景：2026-11-29 对 v2.1.15 做全量静态审查（300 文件 / 111 事件 / 9065 本地化键 /
    857 引用键），结论是「本地化 0 缺口、事件文本 0 缺口、运行期 0 条指向本 mod 的报错」，
    但发现 8 处与 1.4.9 原版脱节或文本缺失，本批一并修掉。
      ① 三教派系描述：士林 / 僧伽 / 道流原先只有名字（aosong_literati / aosong_sangha /
         aosong_daoists），没有 _desc，派系面板说明空白；补 3 条 _desc（新增覆盖件
         main_menu/localization/simp_chinese/AOSONG_religion_l_simp_chinese.yml）。
      ② 六部督理法：allow 是空块，任何满足 potential 的国家都能跳过「六部官僚机构」
         直接采用；恢复原版门槛 has_bureaucracy_of_type = bureaucracy_type:six_boards_bureaucracy，
         并以 has_or_had_tag = GSG 保留澳宋豁免（澳宋的 5 个自有官僚机构里没有六部）。
      ③ 殖民地革命局势：仍是 1.4.4 的 can_end = { always = no }，缺 1.4.5+ 的 outcome 块；
         改为原版 outcome（name = colonial_revolution_never_ends、trigger 恒假），
         「遥遥无期」结局提示恢复（新增覆盖件 in_game/common/situations/colonial_revolution.txt）。
      ④ 中国科技图标：原版 1.4.9 给 29 项中国科技加了 icon =，本 mod 的底本只有 1 条，
         约 28 项回落默认图标；补回 29 条（新增覆盖件 in_game/common/advances/country_chi.txt），
         逐条与原版同名同值。
      ⑤ 法律结构项：01_common 合入 1.4.9 四处（西班牙 adelantamiento 的 D009 海峡之战
         potential_trigger 与 allow_appoint_adelantado_mayor、黄金出口禁令的属国闸、
         reliance_on_local_tribes / cordial_relations 的地块人口修正、津巴布韦 ZMW 条件）；
         纯数值类改动（政治影响力等）仍按作者底本冻结，未合入。
      ⑥ 国号称号：补波兰王冠（has_advance = corona_regni_poloniae）与哈夫斯哈里发
         （has_variable = hafsid_caliphate_name）两支。
      ⑦ 权威变动格式：天朝与南天朝的 celestial_authority 由 VARIABLE_CHANGE_FORMAT
         改为 1.4.9 的 CELESTIAL_AUTHORITY_CHANGE_FORMAT（浮动提示显示「天命权威：+5」）。
      ⑧ 本地化规范：两个 yml 的语言头移到第 1 行（AOSONG_buildings 由构建期机械归位、
         AOSONG_tianren 直接改 overlay），AOSONG_nandu 一处 2 空格缩进改 1 空格，
         AOSONG_events 一处 0 空格改 1 空格。
    构建期新增：normalize() 增加「语言头必须在第 1 行」归位与对应不变式；
      check() 新增 §15 八条回归闸（派系描述 3 键 / 六部法门槛 / outcome 块 /
      icon 29 条 / 01_common 七项结构 / 称号两支 / 两个 IO 的 change_format / 全部 loc 首行）。
    已知未处理：CHI_f 的两条门槛是作者从 1.3 时代就注释掉的（其 form_effect 用
      rtr_recreate_middle_kingdom 直接接管既有天朝，故不能要求「天朝不存在」）；
      作者自定义的 pilgrimage AI 排序（距离公式）与 1.4.9 的不同，属设计差异；
      4 处无引用的脚本定义（aosong_pilgrimage_righteousness_gain / nan_current_celestial_authority /
      aosong_disease_widespread / aosong_righteousness_severe_bonus）保留未删，
      以免与上游作者代码产生同步冲突。

45. 【2026-11-29 换旗改常驻决议（用户当场定案）】4 个新增件 + 4 个改写
    用户要求：换国旗不要放在「成立南天朝」弹出的事件里，改成一个决议 ——
      点一下就触发换旗事件；可以重复点；游戏一开始随时可以换。
    （同轮提出的「南洋十二国禁止 AI 创建/释放」用户明确表示本轮不做。）
    做法：
      · 新增 in_game/common/decisions/aosong_flag_decisions.txt
          决议 aosong_change_flag_decision（decision_category = country_specific_decisions）：
          potential = { has_or_had_tag = GSG }（变身中华后的 CHI 也算宋一系）、
          allow = { always = yes }、不写 only_once（默认可重复）、ai_will_do = 0；
          唯一选项 effect = trigger_event_non_silently = aosong_flag.1。
      · 新增 in_game/events/aosong_flag.txt
          事件 aosong_flag.1「旗章之式」三选一：a 仍循旧旗（清两个变量 → 旗键 GSG）/
          b 金线金盘（置 gold 变量 → GSG_hh_gold）/ c 白线白盘（置 white 变量 →
          GSG_hh_white）；不带任何奖励，可反复触发。
      · 新增 in_game/common/scripted_effects/AOSONG_flag.txt
          aosong_apply_country_flag：变量 → 旗键的唯一解析点（金 → GSG_hh_gold /
          白 → GSG_hh_white / 都无 → GSG）；四处调用 —— 换旗事件三个选项各一次，
          变身中华事件一次。
      · 新增 main_menu/localization/simp_chinese/AOSONG_flag_l_simp_chinese.yml（9 键：
          决议 title/desc/选项 a/效果提示 a_tt + 事件 title/desc/选项 a/b/c）。
      · 改写 main_menu/common/flag_definitions/zz_aosong_flags.txt
          由「一个 GSG 列表里三条 flag_definition 按变量 + 南天朝领袖位仲裁（priority 100）」
          改成「三张旗键各一张列表」：REPLACE:GSG（龙旗）、GSG_hh_gold、GSG_hh_white。
          换键即换整张旗面，点完当场生效 —— 不再依赖「重设同名旗键能不能刷新」
          这种未确证行为，也不再要求南天朝存在（开局即可换）。三条都带
          subject_canton = GSG_dragon_canton，属国角标不变；INJECT:DEFAULT 原样保留。
      · 改写 in_game/events/aosong_nandu.txt
          撤销第 43 条把 .2 改成三选一的改法：回到 1 个选项
          （name = aosong_nandu.2.a，奖励照旧）；删除 immediate 里的
          change_country_flag = GSG —— 否则会以「重设回 GSG」把玩家已选的金/白旗打回龙旗。
      · 改写 in_game/events/aosong_become_china.txt
          change_tag_cosmetic 内部的 change_country_flag = GSG 会把旗键重置，
          其后补一句 aosong_apply_country_flag = yes，按变量把玩家选过的旗刷回来。
      · 改写 main_menu/localization/simp_chinese/AOSONG_nandu_l_simp_chinese.yml
          删 .2.b / .2.c 两键；.2.a 改为「正号称制，四方来贺」；
          .2.desc 删末段「既已正号称制，旗章之式也当一并钦定，以昭示四方」。
    构建期新增不变式（check() §4d）：三张旗键列表与 COA 一一对应、旗定义里不得再出现
      is_leader_of_international_organization、决议不写 only_once 且 ai_will_do = 0、
      事件恰 3 选项且全部走解析效果（不得直接 change_country_flag）、
      aosong_nandu.2 恰 1 选项且不碰旗键/旗变量、变身中华恰 1 处调用、loc 9 键齐全。
    仍需玩家眼睛确认：点决议 → 事件三选一 → 地图旗与属国角标是否当场刷新
      （载入期没有这一步；三张旗的 COA 在前一轮实机已确认能正常渲染）。

46. 【2026-12-02 羁縻四司改共和 + 天朝总督改革 + 南天朝改制行动】5 个新增件 + 6 个改写 + 1 个删除
    用户三轮要求（按时间）：
      ① annexation_speed 回调到 2；四司默认共和；执政官只能是本国当前主流文化与宗教之人；
      ② 执政官头衔与属国名呼应；默认自带天朝总督政府改革（加同化、加异端容忍、加整合）；
      ③ 不设兜底换人（偶发异端执政官不必管，后续选举自然纠正）；
         且南天朝可对同文同教的成员国「改为天朝总督政体」。
    做法：
      · 改写 in_game/common/subject_types/GSG_subject_types.txt
          三司 annexation_speed 1 → 2；四司 government = republic；can_change_heir_selection
          no → yes（疑似连脚本改法一起挡，不放开可能装不上宋制选举）；
          on_enable 尾补 aosong_subject_republic_on_enable，另加 on_monthly / on_disable。
          经略司 can_be_annexed = no，二稿按用户要求撤去 annexation_speed。
      · 新增 in_game/common/scripted_effects/zz_aosong_subject_republic.txt
          on_enable（改共和 + 授改革 + 设选举法）/ maintain（按月补政体、改革、选举法三者，
          不碰现任统治者）/ on_disable（撤改革、复位继承法）。
      · 新增 in_game/common/heir_selections/zz_aosong_subject_republic.txt
          aosong_subject_republic_terms：选举制、48 个月一任、贵族+市民、最多 4 名候选人；
          heir_is_allowed 用 scope:target.culture / scope:target.religion（比「本国当前」
          主流而非写死宋/三教，属国改宗改俗后自动跟随）；
          potential = 共和 +（四司属国 或 已打 nan_celestial_governor 变量者）。
      · 新增 in_game/common/government_types/00_default.txt
          原版整份拷贝，仅 republic 列表首位插一条 aosong_subject_republic_terms；
          与原版 diff = 12 行注释 + 2 行。
      · 新增 in_game/common/government_reforms/zz_aosong_celestial_governor.txt
          unique = yes；country_modifier：人口同化速度 +15%、异端容忍度 +1（全国）、
          整合速度 +20%、政府改革槽 +1（自备一格，避免顶掉原有改革）；
          potential 两臂 = 四司 / 南天朝改制过的成员国。
          一稿的 location_modifier { local_unrest = -0.05 } 二稿按用户要求撤除。
      · 改写 in_game/common/regencies/00_republican_election.txt
          四司无主期同样只挑本国文化 + 宗教的市民；旧有 song_culture 共和分支保持原样。
      · 新增 in_game/common/on_action/zz_aosong_subject_ruler.txt —— 二稿整份删除
          原为 on_new_ruler 即时校验换人；用户定「不设兜底换人」，撤除（src 随之少 1 档）。
      · 改写 in_game/common/customizable_localization/country_ranks.txt
          四司分支之后插 rank_nan_governor（变量 + 共和）→ 国名「总督府」；
          四司分支在上，故四司本国仍显示都护府 / 宣慰司 / 巡检司 / 经略司。
          不新增 has_or_had_tag = GSG，构建不变式计数未变（5 处）。
      · 改写 in_game/common/generic_actions/aosong_nan_tianchao.txt
          新增 aosong_nan_adopt_celestial_governor（type = internationalorganization，
          结构照抄同文件的 aosong_nan_ennoble_subject）：仅同文同教的成员国、5 年冷却、
          花天朝威仪；effect = 先落变量 → 改共和 → 授「天朝总督」→ 设宋制选举，
          不动其属国身份。先落变量是为了让 add_reform 那一刻 potential 即为真。
      · 改写 in_game/common/prices/aosong_nan_v2_prices.txt
          aosong_nan_governor_price = { gold = 100  prestige = 10 }（未注册 _cost_modifier，
          即不吃费用减免；如需可后补）。
      · 新增 main_menu/localization/simp_chinese/zzz_aosong_subject_l_simp_chinese.yml
          rank_duhufu / rank_xunjiansi / rank_tuozhisi 的 _ruler_male/_female
          （都护 / 巡检使 / 经略使；宣慰使沿用作者既有键）、天朝总督改革、宋制选举、
          rank_nan_governor + 总督。
      · 改写 main_menu/localization/simp_chinese/AOSONG_nan_tianchao_l_simp_chinese.yml
          改制行动名称/描述/两条禁用提示/价目名/9 条 WE_PERFORM_* 弹窗键。
    仍需实机确认：
      ① heir_is_allowed 在选举制下是否真的过滤候选人（不过滤也只剩「错人任职一任」）；
      ② 新头衔是否按 country_flavor 选键 + _ruler_male 后缀显示；
      ③ add_reform 是否受 potential 约束（已按「先落变量」写，两种引擎行为都成立）；
      ④ can_change_heir_selection = yes 是否确为脚本改法的前置条件。
    【打包前复核补记 · 2026-12-02】实机第一轮抓到两条加载期报错，均已修：
      · ① price_database.cpp:121「Missing modifier type for price. aosong_nan_governor_price_cost_modifier」
          —— 新价目必须配一个同名 _cost_modifier 修正（否则该价目失效并报错）。补三处：
          main_menu/common/modifier_type_definitions/aosong_nan_tianchao.txt（percent=yes / category=country）、
          main_menu/common/modifier_icons/AOSONG_nan_v2.txt（沿用原版 court_spending_cost.dds）、
          main_menu/localization/simp_chinese/AOSONG_nan_tianchao_l_simp_chinese.yml（NAME / DESC 两键）。
      · ② message_handler.cpp:448「Failed to find message type: PERFORM_aosong_nan_adopt_celestial_governor_ACTION」
          —— generic action 必须登记三条消息类型。补在
          main_menu/gui/messagetypes/aosong_144_messagetypes.txt：WE_PERFORM_<action>_ACTION /
          ACTION_<action>_PERFORMED_ON_US / PERFORM_<action>_ACTION；连带补 11 条变体文案
          （_MAP / _SETUP / _HEADER / _TITLE / _LOG）到同一本地化文件。
          构建不变式「messagetypes 顶层块」由 132 改为 135。
      · 复测（tag v2119c，49 s，只启用本 mod）：上述两报错与 MODIFIER_TYPE_* 噪声全部归零；
        剩余 32 条 Unknown loc key 与上一交付版（v2116）逐键完全一致，属存量噪声。
      · 三个四司头衔键与作者 AFcountry_names_l_simp_chinese.yml 重名，保留「后加载同键覆盖」写法
        （KB 2026-10-30 实跑：普通 localization 目录后加载覆盖生效，覆盖原版 EXIT 成功）；
        代价是日志多 12 条「Duplicate localization key」，属预期，不改成整份覆盖作者文件
        （避免遮蔽作者后续对该 247 键文件的更新）。
      · 版本 2.1.18 → 2.1.19（metadata.json 与构建器的版本断言同步），包名
        崖山之后澳宋传_1.4.9_v2.1.19.zip。

47. 【2026-12-04 体检修复：重复头衔键 + 预览 tooltip 逐 pop 展开】3 个改写 + 1 个构建期剥除 + 3 条 loc
    起因：查「国家界面·事件页（DHE 预览）有概率闪退」时做的全量体检，两条结论落地。
    ① 重复本地化键（W1）—— rank_{duhufu,xunjiansi,tuozhisi}_ruler_{male,female} 共 6 个键
       在作者 AFcountry_names_l_simp_chinese.yml 与我们的 zzz_aosong_subject_l_simp_chinese.yml
       各定义一份（旧称 节度使/转运使/宣抚使 vs 新称 都护/巡检使/经略使），引擎每次启动报
       12 行 pdx_localize.cpp:221 Duplicate localization key，且最终取值取决于加载顺序
       （同一 mod 内同名键走 221，跨 mod 覆盖走 257，两条路径不能假定行为一致）。
       做法：不整份覆盖作者那份 247 键文件（沿用 2026-12-02 的取舍，避免遮蔽作者后续更新），
       改由 tools\build_aosong_144.py 新增 strip_obsolete_rank_titles() 在构建期只删这 6 行；
       新值仍由 zzz_aosong_subject 提供，成为唯一定义。构建器新增 §16 不变式：
       6 键在包内各只出现 1 次、AF 里不得残留、zzz 里必须是新称。
    ② 预览 tooltip 逐 pop 展开（S1）—— aosong_society.1.b / .4.a 与 aosong_economy.5.a 的
       every_pop，原样写在选项里，事件窗与事件预览的 tooltip 会把每一名 pop 渲染成一行
       （一处地点三四十行；1.4.8 官方修的正是这类「tooltip 描述每个受影响 pop」导致的卡死，
       本包 v2.1.4 也修过 558 行的同类问题）。做法：三处一律收进 hidden_effect，外层补一句
       custom_tooltip（aosong_society.1.b_tt / .4.a_tt / aosong_economy.5.a_pop_tt，新 3 键）。
    静态复核：python tools\build_aosong_144.py 全部不变式通过（src 309 文件）；
       AFcountry_names 与上游逐字节比对只剩这 6 行删除；括号/BOM/LF 复检通过；
       python tools\check.py fast 3/3 通过（loc 哈希撞车 0）。
    打包与实机验证（2026-12-04，版本升 2.1.20）：交付包 309 条目（大小与 sha256 以 .agents\docs\mods-status.md 为准，
       此处不写死——本文件在包内，写死的哈希必然与最终包不符）；audit_dist.py 20 个包全通过、verify_delivery.py
       ALL DELIVERIES MATCH SOURCE、check.py fast 3/3。装机后以 18 条 mod 全开启动 72 s：
       Duplicate localization key 12 → 0（作者 AFcountry_names 里 6 键已不再出现）、
       Unknown loc key 0、audit_logs --baseline 的 NEW 段 0 组、18 个 mod 全部匹配 1.4.9、
       crashes\ 无新增目录。事件页悬停的实际手感仍需玩家侧肉眼复核（本机不操作游戏界面）。
