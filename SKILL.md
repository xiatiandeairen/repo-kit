---
name: repo-kit
description: GitHub 上代码之外的文字和流程：给别人的开源项目提 issue、PR 或回复评审，查我在上游还有哪些 PR 和 issue 没结、有哪些相关的进展，体检和补齐自己公开仓的门面（README、About、topics、模板）。只由用户输入 /repo-kit 启动。
disable-model-invocation: true
---

# repo-kit

替用户处理 GitHub 上代码之外的部分：写要发出去的文字、查上游状态、补自己仓的门面。写代码修 bug 不在这里；提交、推送、发 issue、开 PR、发评论、改仓库设置都是对外动作，只给预览和命令，用户当次说"发"才执行那一条。

本 skill 目录下的文件：[style.md](style.md)（写法规范，写任何文字前读）、`bin/status`、`bin/audit`。

## 发出前自查

给用户看预览之前，草稿要达到下面的状态；做不到的，在预览后单独用一行说明。

- 草稿里贴了命令输出、日志或配置片段：公开后不会泄露任何还能用的凭证。装了 gitleaks 时，`gitleaks dir <草稿> --no-banner --redact` 没有发现。
- 草稿涉及本机或工作背景：上游读者只看到和这个项目有关的信息，公司、内部系统、同事、本机路径和用户名一处都不出现；拿不准算不算的，预览后问用户。
- 草稿引用了提交号、`文件:行` 或运行输出：维护者照着点开或复现，看到的和草稿写的一致。也就是提交在上游能看到，行号对应当前提交，输出来自这次运行。

## 给上游提 issue、PR 或回复评审

1. 确定上游仓（`owner/repo`）和这次要说的事：PR 读本地分支相对上游的提交和 diff，issue 读用户描述和复现材料，回复评审读该条的完整讨论（含行内评审意见）。完成判据：能用一句话说出改了什么、坏了什么，或对方问了哪几件事。
2. 读上游规矩，只给自己用，不列给用户：用 `gh api repos/<owner>/<repo>/contents/<dir> -q '.[].name'` 列出根目录、`.github/`、`.github/ISSUE_TEMPLATE/`、`docs/`，按文件名不区分大小写找 contributing、agents.md、issue 和 pull_request 模板（如 uniffi-rs 的是 `docs/contributing.md`），读这些文件；`gh pr list -R <owner>/<repo> --state merged -L 10 --json title,body,commits` 看已合并 PR 的标题、描述、提交格式和有没有 `Signed-off-by`；找对 AI 参与的要求。上游没有指南就跟随已合并 PR 的多数写法。
3. 写正文：按 style.md 的「适用顺序」写，存到 `~/.cache/repo-kit/drafts/<owner>-<repo>-<issue|pr|comment>-<YYYYmmdd-HHMMSS>.md`。PR 逐个核对提交标题是否符合上游格式，不符的改掉或在预览后说明。完成判据：上游模板的每个字段都有内容或写明不适用。
4. 按「发出前自查」过一遍。完成判据：三条效果都成立，或者不成立的已经写进预览后的说明。
5. 交付预览，只含要发出去的东西：
   - 一行写发到哪（仓库、issue / PR / 评论、编号或分支）和标题；
   - 正文原样贴出；
   - 只在有需要用户定的事时多写一行，如上游要求声明 AI 参与、要求 `Signed-off-by`、修复提交还没推送。

   不写草稿路径、规矩清单、自查过程。用户说"发"才执行 `gh issue create` / `gh pr create` / `gh pr comment`（`--body-file` 指向草稿），执行后给出链接。

## 跟进上游未结项

1. 运行 `bin/status`。退出码 1 表示 gh 不可用（未登录、令牌无效、被限流），把报错原样告诉用户，不拼凑结果。脚本已给出每条的"相关"：别人引用了这条的 issue / PR，以及我的 PR 打开后已合并或仍开着、和我改了同样文件的 PR（多个 PR 都改的公共文件不算）。
2. 补关键词查找：对每一条，从标题和正文取 2～3 个能区分问题的词（报错原文、函数名、命令名），运行 `gh search issues "<词>" -R <owner>/<repo> --state all -L 10` 和 `gh search prs "<词>" -R <owner>/<repo> --state all -L 10`，只保留读过正文后确实相关的。
3. 判断每个相关项意味着什么，写成一句结论：可能已被它解决（说出依据，如它的 diff 改了同一函数）、重复报告、可以一起推动（同一问题的其他报告者或 PR）、会和我的 PR 冲突。看不出关系的不写。
4. 交付表格：在等你的排在前面，列出在等谁、依据、相关结论和链接。"在等谁"按最后一条人工回复判断，机器人评论不算；最后一条是要求修改的评审时注明。
5. 用户要回复或跟进某一条时，按「给上游提 issue、PR 或回复评审」走。

## 体检和补齐自己的公开仓

1. 运行 `bin/audit`：列出公开、原创、未归档仓的社区健康度和缺项。退出码 1 的处理同上。
2. 问用户补哪些仓的哪些项。完成判据：拿到明确的清单。
3. 写 README：按 style.md 的「README」一节，以 agent-quay 的 README 为范本（`~/Workspace/self/agent-quay/README.md`）。先读仓库代码、现有 README、`--help` 输出和测试，弄清它解决什么问题、怎么装、怎么用、怎么工作；按项目规模选章节；用法和输出样例在本机真实运行后贴；演示交给 demo-reel skill 录制。英文和中文两份同时写，结构一一对应。
4. 其他文件类缺项（CONTRIBUTING、issue 和 PR 模板、行为准则、LICENSE）：按 style.md 写。所有文件写在用户本地的检出里（通常在 `~/Workspace/self/<仓名>`；没有检出就告诉用户），写完按「发出前自查」过一遍，不提交。
5. 设置类缺项（简介、topics、主页）：列出 `gh repo edit <owner>/<repo> --description "…" --add-topic … --homepage …` 命令，逐条等用户确认后执行。自定义社交预览图只能在仓库网页的 Settings 里上传，告诉用户位置。
6. 交付：每个仓改了哪些文件（未提交）、哪些命令已执行、哪些还等用户处理。
