<div align="center">

# repo-kit

**处理 GitHub 上代码之外那部分工作的 Claude Code skill。**

按各项目自己的规矩写好的上游 issue、PR 和评审回复，一张表看清还开着的条目在等谁，<br>
公开仓门面体检、Release 说明，以及保留、归档、删除的盘点建议。你说"发"之前什么都不发。

[![Claude Code skill](https://img.shields.io/badge/Claude%20Code-skill-d97757)](#安装)
[![Requires gh](https://img.shields.io/badge/requires-gh%20%2B%20jq-24292f?logo=github)](#安装)
[![Tests](https://img.shields.io/badge/tests-offline-brightgreen)](#参与开发)
[![Skill language](https://img.shields.io/badge/skill%20text-Chinese-red)](SKILL.md)
[![License](https://img.shields.io/badge/license-MIT%20%2F%20Apache--2.0-blue)](#许可证)

[English](README.md) · 简体中文

[快速开始](#快速开始) · [用法](#用法) · [它会运行什么](#它会运行什么) · [Skill 正文](SKILL.md) · [写法规范](style.md)

</div>

<br>

`bin/audit` 的真实输出，17 行里截取 3 行：

```console
$ bin/audit
账号 xiatiandeairen 的公开原创仓（未归档）：17 个，缺项多的排在前面

| 仓库 | 健康度 | 缺 |
| --- | --- | --- |
| repo-kit | 28% | topics、主页、自定义预览图、中文 README、演示、LICENSE、贡献指南、issue 模板、PR 模板、行为准则 |
| knowledge-base | 28% | topics、主页、自定义预览图、演示、LICENSE、贡献指南、issue 模板、PR 模板、行为准则 |
| agent-quay | 42% | topics、主页、自定义预览图、贡献指南、issue 模板、PR 模板、行为准则 |
```

<sub>暂无录制的演示。</sub>

## 目录

- [为什么需要 repo-kit](#为什么需要-repo-kit)
- [快速开始](#快速开始)
- [安装](#安装)
- [用法](#用法)
- [它会运行什么](#它会运行什么)
- [参与开发](#参与开发)
- [许可证](#许可证)

## 为什么需要 repo-kit

写代码 agent 已经很擅长。开源工作剩下的部分是文字和跟进：PR 描述要套一个你从没读过的上游模板，bug 报告里不小心贴进了令牌或本机路径，PR 散在各个项目里、不知道每条在等谁，公开仓缺另一种语言的 README、缺 LICENSE，还有一堆 fork 不敢删，因为有的里面还有没合的工作。

| 问题 | repo-kit 怎么做 |
| --- | --- |
| 每个上游都有自己的模板、提交格式、`Signed-off-by` 要求或 AI 参与声明 | 读上游的贡献指南、AGENTS.md 和模板，再看最近 10 个已合并 PR，按那个样子写 issue、PR 或评审回复 |
| 草稿泄露凭证、本机路径或工作背景；引用的行号对不上 | 给你看预览前先自查：没有还能用的凭证（装了 gitleaks 时会扫）、没有本机和公司信息、引用的提交上游看得到、`文件:行` 对应当前提交 |
| PR 和 issue 散在各个项目，不知道谁在卡 | `bin/status` 列出每条在等谁（按最后一条人工回复，机器人不算）、CI 状态，以及相关项：交叉引用和改了同样文件的其他 PR |
| 公开仓缺半份 README、模板、LICENSE、topics | `bin/audit` 按仓列出缺项；agent 把文件写进你的本地检出，设置类给出 `gh repo edit` 命令 |
| Release 说明是提交信息的堆砌 | 只写用户感受得到的变化，按 Keep a Changelog 的方式分组（Added、Changed、Removed、Fixed 等），交给仓库自己的发版命令 |
| 仓和 fork 太多，删一个怕丢工作 | `bin/inventory` 找出每个 fork 里你自己的东西（开着的 PR、有上游没有的提交的分支），这类 fork 从不标成可删 |

repo-kit 不写代码、不修 bug。别人看得到的动作（issue、PR、评论、发版、改设置、归档、删仓）都只给预览或命令，你对那一条说"发"才执行。

## 快速开始

```sh
git clone https://github.com/xiatiandeairen/repo-kit.git
ln -s "$PWD/repo-kit" ~/.claude/skills/repo-kit
gh auth status   # gh 需要已登录
```

然后在 Claude Code 里：

```text
/repo-kit 查我在上游没结的 PR 和 issue
```

agent 会运行 `bin/status`，回复一张未结项表格，等你处理的排在前面。

## 安装

前置要求：

- [Claude Code](https://docs.claude.com/en/docs/claude-code)（skill 设了 `disable-model-invocation: true`，只在你输入 `/repo-kit` 时加载）
- 已登录的 [`gh`](https://cli.github.com/)，以及 [`jq`](https://jqlang.github.io/jq/)
- [`gitleaks`](https://github.com/gitleaks/gitleaks)，可选：装了的话，草稿给你看之前会先扫一遍凭证

```sh
git clone https://github.com/xiatiandeairen/repo-kit.git
ln -s "$PWD/repo-kit" ~/.claude/skills/repo-kit
```

仓库根目录就是 skill 目录。skill 正文（[`SKILL.md`](SKILL.md)）和写法规范（[`style.md`](style.md)）是中文，脚本输出的表格也是中文；发给上游项目的文字用英文，除非该项目以其他语言为主。

## 用法

每次都以 `/repo-kit` 开头：

| 你说 | 你得到 |
| --- | --- |
| `/repo-kit 把这个分支给 <owner>/<repo> 提个 PR` | 一份预览：发到哪、标题、原样会发出的正文；只有需要你定的事（AI 参与声明、`Signed-off-by`、提交还没推送）才多一行 |
| `/repo-kit 给 <owner>/<repo> 提个 bug：……` | 按上游模板写的 issue 预览，含步骤、预期、实际、版本 |
| `/repo-kit 回复 <owner>/<repo>#<n> 的评审` | 按对方顺序逐条回答的回复，提交号和 `文件:行` 已对照上游核对 |
| `/repo-kit 还有什么没合` | `bin/status` 的表格：每条在等谁、依据、相关项各一句结论、链接 |
| `/repo-kit 体检公开仓` | `bin/audit` 的缺项表；你选定仓和缺项后，文件写进本地检出（不提交），设置类给出 `gh repo edit` 命令 |
| `/repo-kit 给 <repo> 写下一版的 Release` | 版本号和推算理由（按上一个 tag 以来的提交走 semver）、Release 说明、仓库自己的发版命令及其预览输出 |
| `/repo-kit 盘点我的仓` | 每个仓一条保留、归档、设为私有或删除的建议；之后对你选定的仓逐条列命令和代价，你说执行哪条才执行哪条 |

看完预览说"发"，agent 用草稿执行 `gh issue create`、`gh pr create` 或 `gh pr comment`，并给出链接。

### 脚本

三个脚本都只读，可以单独运行：

```sh
bin/status            # 未结项：你在别人仓里提的，加上别人在你仓里提的
bin/audit             # 公开、原创、未归档仓的社区健康度缺项
bin/inventory         # 名下全部仓，附保留、归档、删除所需的事实（约 2 分钟）
bin/status --json     # 每个脚本都支持 --json，输出机器可读的行
```

一次真实的 `bin/status` 运行，3 行里截取 1 行：

```console
$ bin/status
账号 xiatiandeairen 的未结项：你在别人仓里提的，加上别人在你仓里提的，共 3 条（等你的排在前面）

| 在等谁 | 类型 | 仓库 | 标题 | CI | 依据 | 相关 | 更新 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 对方 | PR | swiftlang/swift-build | [[Caching] Re-enable the Swift prefixMapping test and cover packages compiling from WORKSPACE_DIR](https://github.com/swiftlang/swift-build/pull/1995) | — | 还没有人回复 | — | 2026-11-17 |
```

| 退出码 | 含义 | 下一步 |
| --- | --- | --- |
| 0 | 表格已输出 | 阅读表格 |
| 1 | `gh` 无法回答（未登录、令牌无效、被限流）；标准输出为空，不会出现残缺的表 | 修好 `gh auth` 后重跑；报错在标准错误里 |

已知局限：fork 分支的提交邮箱没有绑定到你的 GitHub 账号时，`bin/inventory` 认不出它是你的。删这类 fork 前，先在网页的分支列表里看一眼。

## 它会运行什么

- `bin/status`、`bin/audit`、`bin/inventory`：对 GitHub 的只读 `gh api` GraphQL 和 REST 查询，用 `jq`（`lib/*.jq`）处理，从不改动任何仓。
- 写草稿时：只读的 `gh api`、`gh pr list`、`gh search`，用来读上游规矩和相关项；草稿存在 `~/.cache/repo-kit/drafts/`。
- 只有你对那一条说"发"之后：`gh issue create`、`gh pr create`、`gh pr comment`、`gh release create` 或仓库自己的发版命令、`gh repo edit`、`gh repo archive`、`gh repo delete`。

所有网络流量都经你自己的 `gh` 登录发往 GitHub；repo-kit 不发遥测。

## 参与开发

- 提交改动前运行 `tests/run`。它是离线的：把 `tests/fixtures/` 里录好的 GitHub 返回喂给 jq 逻辑，并检查 `style.md` 的每条规则都标了出处。
- 验收场景在 [`evals/scenarios.md`](evals/scenarios.md)，最近一次结果在 [`docs/validation.md`](docs/validation.md)；改了 `SKILL.md` 或 `style.md` 后，重跑相关场景。

## 许可证

可任选 [Apache License, Version 2.0](LICENSE-APACHE) 或 [MIT license](LICENSE-MIT)。
