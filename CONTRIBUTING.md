# 协作指南

本仓库是《崖山之后——澳宋传》（创意工坊 [3659397934](https://steamcommunity.com/sharedfiles/filedetails/?id=3659397934)）
的开发仓库，原作者为主作者。协作者按「分支 → Pull Request」提交，合并前请保证默认分支随时可打包。

## 简中文案

事件与对白用浅近文言或带古意的白话，诗词典故须合乎人物与时代。玩法说明用通俗白话，写清条件、代价、效果和期限。改稿前请读[澳宋简中文案规范](docs/writing-style.md)。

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

## 脚本修改后的自检

在仓库根目录用 Python 3.10 或以上版本运行 `python dev/check_scripts.py`。脚本只读游戏文件，不需要安装游戏或第三方库。它检查括号、事件编号、按键型数据库顶层重名、简中键与编码，并核对澳宋历史事件日期、君相之衡的政策序号、修正名称和参数化效果调用。

- 历史事件的两处日期要一起改。原生事件窗口负责排期，事件自身条件还要覆盖直接触发。大宋和中华两个标签同时保留，历史标签限制用来排除其他中华政权。
- 共用脉冲只追加子入口。触发条件放在子入口，避免影响其他文件。开局数据按原编码保存，不能套用本地化文件的 BOM 规则。
- 修改君相之衡时从 [月结入口](in_game/common/on_action/AOSONG_polity.txt) 追踪调用顺序。三维计算与派发共用[能力脚本](in_game/common/scripted_effects/AOSONG_polity_ability.txt)，案件和会议共用[主办评分](in_game/common/scripted_effects/AOSONG_polity_case.txt)，颁行和留议共用[终局清理](in_game/common/scripted_effects/AOSONG_polity_enact.txt)。如改动分档或上限，同步检查静态修正、本地化和试算页。
- 注释优先说明作用域、执行顺序及容易误删的条件。数值以定义为准，调整历史和分工留在提交说明中。检查脚本不验证引擎作用域、数值实际生效和跨月时序，这些仍需[实机回归](docs/dsh-balance-review.md)。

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

版本号是发版的唯一开关，**只由主维护者决定**；改内容不自动升号。流程固定为
「预览版 → 验证 → 正式版」，任何新版本号都不得跳过预览直接发正式版。

### 版本号

- 版本号只改 `.metadata\metadata.json` 的 `version`，它是包名、tag 名与 CI 校验的唯一来源；
- 正式版 `x.y.z`，预览版 `<同一版本号>-preview.N`（如 `2.1.28-preview.1`、
  `2.1.28-preview.2`）；每个新版本号的第一个 tag 必须是 `vx.y.z-preview.1`；
- 换版本号时同步四处，缺一处 CI 或玩家侧就会对不上：
  `.metadata\metadata.json`、`CHANGELOG.md` 顶部段落、`README.txt` 的「本说明对应版本」、
  `README.md` 版本线表格；
- `README.txt` 的预览版写法：`本说明对应版本：v2.1.28-preview.1（2.1.28 的预览版）`；
- 预览版不得标成正式版、不得上传创意工坊；正式版发布后再把 `README.txt` 与版本线改成正式号。

### 发布预览版（每个新版本的第一步）

1. 确认 `main` 上内容完整，`CHANGELOG.md` 顶部有 `## vx.y.z-preview.N · <一句话>` 段落，并带
   `> **预览**：本版为 x.y.z 的预览，……正式 x.y.z 另行发布。` 引言；
2. 提交 `chore(release): x.y.z-preview.N`；
3. `git tag -a vx.y.z-preview.N -m "…"` → `git push origin main` → `git push origin vx.y.z-preview.N`；
4. CI 自动打包并发 **Pre-release**（标签含 `preview` / `beta` / `alpha` / `rc` 时）；
5. 把 Release 链接交给测试者，**不动创意工坊**。

### 发布正式版

正式版的前提是**同一版本号的 preview.N 已存在且验证通过**：

- CI 在打包前检查 `vx.y.z-preview.*` 是否存在，不存在直接失败（硬门禁，绕不过）；
- 正式 tag 仍须满足「tag 名 = `v` + metadata 版本」「`CHANGELOG.md` 有同 tag 段落」；
- 正式版才上传创意工坊，且必须是 CI 或维护者本地产出的干净包
  （只含 `in_game\` / `main_menu\` / `.metadata\` / `README.txt`），不得把仓库根目录、
  `.git\`、`dev\`、`CHANGELOG.md`、`README.md` 一起传上去；
- 发布后把 `README.txt` 与 `README.md` 的预览标注改成正式号，CHANGELOG 保留 preview 段落。

### 发版纪律

- 协作者只改内容、开 PR；版本号与 tag 由主维护者确认后统一打，避免预览 / 正式错位。
- **已发布的 tag 不移动、不重建**；`main` 只前进。
- 误把预览内容发成正式版时，唯一允许的补救：**撤下该 Release（Delete release）并删除对应
  tag**，把版本号改为 x.y.z-preview.1（或对应的 preview.N）、补预览标注后重发。此操作只限
  主维护者，且必须在发布后尽快做；
  删 tag 前先确认没有外部引用（安装说明、工坊公告等）。
- 版本号、tag 名、CHANGELOG 标题、Release 标题四者必须一致；预览版不得出现「正式版」字样。
- 带 `preview` / `beta` / `alpha` / `rc` 的标签自动发成 **Pre-release**，不会顶掉最新正式版。
- **创意工坊只上传最新正式版**；预览版只在 Releases 里发 Pre-release，不上工坊，
  也不建议用它跑长期存档。
- **该段落玩家会原样读到**：只写玩法、数值与已知限制；脚本键名、文件路径、日志行数、
  自检脚本名这类工程细节写在 PR 描述或维护者文档里，不进 CHANGELOG。

### 发版检查表

- [ ] `metadata.json` 的 `version` 与准备打的 tag 一致（`v` + 版本号）
- [ ] 新版本号已有 `vx.y.z-preview.N`，且预览已验证（正式版）
- [ ] `CHANGELOG.md` 顶部有同 tag 段落，无脚本键名 / 文件路径 / 日志行数
- [ ] `README.txt`、`README.md` 的版本标注与预览 / 正式身份一致
- [ ] 提交信息 `chore(release): x.y.z` 或 `x.y.z-preview.N`
- [ ] `git status --short` 干净，未夹带未完成改动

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
