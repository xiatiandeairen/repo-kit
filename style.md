# 写法规范

repo-kit 写 issue、PR 描述、评审回复、提交信息、README、Release 说明时按这份规范。每条规则后的方括号是出处，见文末。

## 适用顺序

1. 上游仓有模板、贡献指南或 AGENTS.md：按上游写，字段、顺序、标题格式都照它；本规范只补上游没要求的部分。
2. 上游什么都没有：先看它最近 10 个已合并 PR 的标题和描述格式，跟随多数；再按本规范。
3. 自己的仓：先沿用这个仓已有的写法（Release 分组、tag 名、Release 标题，如 agent-quay 的 Breaking 一组、tag `v0.6.0`、标题 `aq 0.6.0`），没有的再按本规范。[U]
4. 上游要求说明 AI 参与（如 Kubernetes PR 模板的 "AI usage disclosure" 一栏）：写在 PR 描述里照实说明；提交信息不写 AI 署名。

对外文字用英文，除非上游以其他语言为主；README 例外，见「README」一节。

## bug issue

- 第一目标是让维护者亲眼看到失败：给出对方照做就能复现的步骤，能缩成最小例子就缩。[T]
- 分开写「预期看到什么」和「实际看到什么」；错误信息原样贴，尤其是带编号的。[T]
- 写清版本和环境（工具版本、系统、架构）。[T][R]
- 自己做过诊断可以写，但症状照样要写全；推测的原因标成推测。[T]
- 标题一句话说清现象，读者不点开也知道是什么问题。[R]

## PR 描述

- 第一行单独成立：一句完整的祈使句，说清这个 PR 具体做了什么，读者只看这一行就能区分它和别的 PR。[G]
- 正文写为什么：要解决的问题、为什么这样解决、这个做法的不足。[G]
- 写怎么验证的：跑了哪些测试、手动步骤、前后对比。[K]
- 关联对应的 issue（`Fixes #123`）。[K]
- 有用户能感知的变化时单独说明。[K]
- 外链可能失效或无权限，正文要带够上下文，不只放链接。[G]

## 评审回复

- 逐条回答对方提的每个问题和要求，顺序跟对方一致；做了的说做了什么，没做的说为什么。[GH]
- 每个结论配证据：新的提交号、测试名和它在修复前后的结果、真实输出原样贴；引用的提交和 `文件:行` 发之前确认在远端、在当前提交上。[A]
- 对方要你选择或你拿不准的事，单独列成问题，让对方能直接回答。[GH]
- 本机环境的问题（hook、缓存、网络、本机工具缺失）只在影响结论时写，写成一句话。[U]

## 提交信息

- 标题和正文之间空一行。[B]
- 标题约 50 字符，72 字符为硬上限；不以句号结尾；用祈使语气。[B]
- 正文 72 字符换行，写改了什么、为什么，而不是怎么改的。[B]
- 上游仓：跟随上游已合并提交的格式（大小写、是否带 type 或模块前缀）。[A]

## README

范本是 agent-quay 的 README（本地 `~/Workspace/self/agent-quay/README.md`）。按项目规模取舍章节：首屏、演示、Why、Quick start、Usage、License 必有，其余章节有实际内容才写，不凑数。[U]

- 首屏居中：logo、项目名、加粗的一句话定位（它是什么、给谁用）、一两行价值说明、一排徽章（版本、许可、平台、语言版本、安装方式）、中英切换链接、到关键章节的快速导航。[Q]
- 首屏下紧跟演示（GIF 或视频），用小字注明演示是真实调用、剪掉了哪些等待。[Q]
- 超过 100 行加目录。[S]
- Why：先写读者遇到的场景和痛点，再用「问题 → 它怎么解决」的表格对照，最后一句说清边界（它不做什么）。[Q]
- Features：每条是加粗的短句加一句解释，写读者得到什么，不写实现。[Q]
- Quick start：最少步骤，命令能直接复制运行，结尾一句说做完之后会发生什么。[Q]
- Install：先写前置要求，再列各安装渠道；附带插件或钩子时写清它包含什么、不包含什么、会不会联网。[Q]
- Usage：常用命令带行尾注释；贴真实运行的输出样例；有退出码或状态值时列表说明每个值和调用方下一步做什么。[Q]
- Configuration：一份带注释的完整示例，写配置文件位置和默认值。[Q]
- How it works：一张图（Mermaid）加三四条要点，深入设计链接到单独文档。[Q]
- 会执行外部命令或联网的工具，单列「它会运行什么」和 Privacy：列出调用的命令、发出的数据和关闭方法。[Q]
- FAQ 用 `<details>` 折叠，问题写成读者的原话。[Q]
- Contributing 写提交前要跑的命令和要读的文档；License 写许可证并链接文件。[Q][S]
- 中英分文件：`README.md` 英文、`README.zh-CN.md` 中文，结构一一对应，两份顶部互相链接。[U]
- README 用到的素材（logo、演示 GIF、截图）都放仓库根的 `assets/`，README 用相对路径引用；和 demo-reel 产出 GIF 的位置一致，录完不用挪。[U]

## Release 说明与 CHANGELOG

- 写给人看，不是提交记录的转储；只写用户感受得到的变化：文档、测试、内部重构不写，改了用户会碰到的东西（插件、hook、命令输出、退出码）的 refactor 要写。[KC]
- 按 Added、Changed、Deprecated、Removed、Fixed、Security 分组；最新版本在前，每个版本写日期。[KC]
- CHANGELOG 顶部保留 Unreleased 一节，平时把变化记在这里。[KC]
- 有 CHANGELOG 时，Release 说明的正文和 CHANGELOG 里这一版的那节写一样的内容，不两处各写一套。[KC]

## 社区文件

自己的公开仓按需提供：LICENSE、CONTRIBUTING、issue 模板、PR 模板、行为准则；体检以 GitHub 社区健康度为准。[H]

## 出处

- [T] Simon Tatham, How to Report Bugs Effectively — https://www.chiark.greenend.org.uk/~sgtatham/bugs.html
- [R] rust-lang/rust issue 模板 — https://github.com/rust-lang/rust/tree/master/.github/ISSUE_TEMPLATE
- [G] Google Engineering Practices, Writing good CL descriptions — https://google.github.io/eng-practices/review/developer/cl-descriptions.html
- [K] Kubernetes PR 模板 — https://github.com/kubernetes/kubernetes/blob/master/.github/PULL_REQUEST_TEMPLATE.md
- [B] Chris Beams, How to Write a Git Commit Message — https://cbea.ms/git-commit/
- [S] standard-readme — https://github.com/RichardLitt/standard-readme
- [KC] Keep a Changelog 1.1.0 — https://keepachangelog.com/en/1.1.0/
- [H] GitHub Docs, Setting up your project for healthy contributions — https://docs.github.com/en/communities/setting-up-your-project-for-healthy-contributions
- [Q] agent-quay README（README 范本） — https://github.com/xiatiandeairen/agent-quay/blob/main/README.md
- [GH] Google Engineering Practices, How to handle reviewer comments — https://google.github.io/eng-practices/review/developer/handling-comments.html
- [A] repo-kit 对齐卡（M1 演示；上游规矩优先） — https://claude.ai/artifact/KDC2uEjJkz87Vm2Hm4qePe
- [U] 用户规则：~/dotfiles/agent/rules/authority.md（提交红线）、outcomes.md（语言）；2026-11-22 用户确认的 README 章节取舍、评审回复写法和自有仓沿用已有写法；2026-12-11 用户确认 README 素材统一放 `assets/`
