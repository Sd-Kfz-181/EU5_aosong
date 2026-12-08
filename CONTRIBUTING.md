# 协作指南

本仓库是《崖山之后——澳宋传》（创意工坊 `3659397934`）的开发仓库。原作者为主作者，
其余协作者按「分支 → Pull Request」提交，`main` 保持随时可打包的状态。

## 仓库结构

仓库根目录就是模组目录本身：

| 路径 | 内容 |
| --- | --- |
| `in_game\` | 规则层：事件、决议、法律、政府改革、建筑、兵种、地图与省份数据、本地化 |
| `main_menu\` | 启动层：开局剧本、旗章、GUI、界面本地化 |
| `.metadata\` | 模组元数据与缩略图（`version` 是唯一版本来源） |
| `README.txt` | 作品自带说明 |
| `CHANGELOG.md` | 版本沿革，与 tag 对应 |

新文件放在与游戏一致的路径下；覆盖原版文件时，在文件头写清改了什么、为什么。

## 怎么改

- **数据 / 本地化 / 事件**：直接改对应文件，改完在 PR 描述里写「测了什么、没测什么」。
- **本地化**：文件名必须是 `*_l_<语言>.yml`（写成 `_zh.yml` 会被整份跳过且零报错）；
  必须 **UTF-8 BOM + LF**；首行语言头（`l_simp_chinese:`），键在其下缩进 1 空格。
- **事件**：必须有 `outcome = neutral|positive|negative`；事件文件里**不能**用
  `INJECT:` / `REPLACE:`。
- **按键型数据库**（`common\heir_selections` 等）跨文件同名 key 会被丢弃 → 用
  `REPLACE:` 整块替换，派生块（`*_map`）也要一起。
- **池 / 表类脚本 map**（如 `coat_of_arms\template_lists\` 的根键）跨文件同名会**整份覆盖**
  原版且不报错，症状是载入期崩游戏 → 要把原版整份拷进来再追加，不要另起一份只写新增条目。
- **数值**：尽量写游戏内官方简中名（如「官僚部门维护效率」「最大识字率」），脚本键名放附录。

## 分支与提交

> **协作者分两种走法**：有 **Write** 权限的可以直接在本仓库开分支推；只有 **Read**
> （或拿不到 Write）的请走下面的 **fork + PR**，效果一样。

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

# 2. 从最新主干开分支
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

- 提交信息用 **Conventional Commits**：`type(scope): 中文说明`，正文写「为什么；
  复现步骤、权衡、未验证项放这里」。
- `type` 取 `feat` / `fix` / `docs` / `refactor` / `perf` / `test` / `chore` / `build` / `ci`。
- **一个提交一个主题**；版本号变更单独一条 `chore(release): x.y.z`。
- 不提交：`*.zip`、打包中间产物、编辑器配置、本机路径的草稿。

## 字节稳定

`.gitattributes` 已设 `* -text`（禁止行尾转换），本地化文件依赖 **BOM + LF**。
提交前如果 `git status` 显示某个整文件都在改动，多半是编辑器把行尾或 BOM 改了——
`git checkout -- <文件>` 撤回后重改，别把这种 diff 混进功能提交。

## 测试

1. 把仓库根（`in_game\`、`main_menu\`、`.metadata\` 这一层）放到
   `…\Documents\Paradox Interactive\Europa Universalis V\mod\aosong_144\`；
2. 启动器里启用，游戏版本 1.4.9，语言简体中文；
3. 开局跑一遍改动涉及的功能，看 `…\Europa Universalis V\logs\error.log`；
4. PR 里写：改了什么、怎么验的、`error.log` 有没有新增报错（贴关键行）。

**没做实机验证的改动必须注明**，不要写成「已验证」。

## 版本与 tag

- 版本号只改 `.metadata\metadata.json` 的 `version`；
- 发布时单独提交 `chore(release): x.y.z`，然后 `git tag -a vx.y.z -m "…"` 并推送；
- **已发布的 tag 不移动、不重建**。

## PR 检查表

- [ ] 只改该主题相关的文件，没有夹带格式重整
- [ ] 本地化文件 `*_l_<语言>.yml` + BOM + LF
- [ ] 事件有 `outcome`，没在事件里用 `INJECT:`/`REPLACE:`
- [ ] 覆盖原版的文件头写了改动说明
- [ ] 提交信息符合 `type(scope): 中文说明`，正文写了「为什么」
- [ ] 写清测试方式与未验证项
- [ ] 没有提交 `*.zip` 或中间产物
