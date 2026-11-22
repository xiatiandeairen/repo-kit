# 写法规范

repo-kit 写 issue、PR 描述、提交信息、README、Release 说明时按这份规范。每条规则后的方括号是出处，见文末。

## 适用顺序

1. 上游仓有模板、贡献指南或 AGENTS.md：按上游写，字段、顺序、标题格式都照它；本规范只补上游没要求的部分。
2. 上游什么都没有：先看它最近 10 个已合并 PR 的标题和描述格式，跟随多数；再按本规范。
3. 自己的仓：按本规范，提交信息另按「提交信息」一节的自有仓规则。
4. 上游要求说明 AI 参与（如 Kubernetes PR 模板的 "AI usage disclosure" 一栏）：写在 PR 描述里照实说明；提交信息不写 AI 署名。

对外文字用英文，除非上游以其他语言为主。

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

## 提交信息

- 标题和正文之间空一行。[B]
- 标题约 50 字符，72 字符为硬上限；不以句号结尾；用祈使语气。[B]
- 正文 72 字符换行，写改了什么、为什么，而不是怎么改的。[B]
- 自己的仓：用 `type: subject` 格式 [C]，type 只用 feat、fix、refactor、docs、style、test、chore、perf；subject 小写开头；不加 AI 署名尾注。[U]
- 上游仓：跟随上游已合并提交的格式（大小写、是否带 type 或模块前缀）。[A]

## README

- 必有：标题、一句话简介、安装、用法；超过 100 行加目录。[S]
- 可选：徽章、背景、API、维护者、致谢、贡献、许可证，按需加。[S]
- 安装命令能直接复制运行；首屏有演示（GIF 或视频）。[A]
- 中英分文件：`README.md` 英文、`README.zh-CN.md` 中文，两份顶部互相链接。[U]

## Release 说明与 CHANGELOG

- 写给人看，不是提交记录的转储；只写用户感受得到的变化，内部重构不写。[KC]
- 按 Added、Changed、Deprecated、Removed、Fixed、Security 分组；最新版本在前，每个版本写日期。[KC]
- CHANGELOG 顶部保留 Unreleased 一节，平时把变化记在这里。[KC]

## 社区文件

自己的公开仓按需提供：LICENSE、CONTRIBUTING、issue 模板、PR 模板、行为准则；体检以 GitHub 社区健康度为准。[H]

## 出处

- [T] Simon Tatham, How to Report Bugs Effectively — https://www.chiark.greenend.org.uk/~sgtatham/bugs.html
- [R] rust-lang/rust issue 模板 — https://github.com/rust-lang/rust/tree/master/.github/ISSUE_TEMPLATE
- [G] Google Engineering Practices, Writing good CL descriptions — https://google.github.io/eng-practices/review/developer/cl-descriptions.html
- [K] Kubernetes PR 模板 — https://github.com/kubernetes/kubernetes/blob/master/.github/PULL_REQUEST_TEMPLATE.md
- [B] Chris Beams, How to Write a Git Commit Message — https://cbea.ms/git-commit/
- [C] Conventional Commits 1.0.0 — https://www.conventionalcommits.org/en/v1.0.0/
- [S] standard-readme — https://github.com/RichardLitt/standard-readme
- [KC] Keep a Changelog 1.1.0 — https://keepachangelog.com/en/1.1.0/
- [H] GitHub Docs, Setting up your project for healthy contributions — https://docs.github.com/en/communities/setting-up-your-project-for-healthy-contributions
- [A] repo-kit 对齐卡（M1 演示；上游规矩优先） — https://claude.ai/artifact/KDC2uEjJkz87Vm2Hm4qePe
- [U] 用户规则：~/dotfiles/agent/rules/authority.md（提交红线）、outcomes.md（语言）
