---
name: repo-kit
description: GitHub 上代码之外的文字和流程：给别人的开源项目提 issue 或 PR 前读懂规矩并写草稿、查我在上游还有哪些 PR 和 issue 没结、体检和补齐自己公开仓的门面（README、About、topics、模板）、给自己的仓写 PR 描述和提交信息。用户说"提 issue""写 PR""还有什么没合""体检仓库""补 README"时使用。
---

# repo-kit

替用户处理 GitHub 上代码之外的部分：读规矩、写草稿、查状态、补门面。写代码修 bug 不在这里；提交、推送、发 issue、开 PR、发评论、改仓库设置都是对外动作，只交草稿和命令，用户当次说"发"才执行那一条。

本 skill 目录下的文件：[style.md](style.md)（写法规范，写任何文字前读）、`bin/status`、`bin/audit`、`bin/check`。

## 给上游提 issue 或 PR

1. 确定上游仓（`owner/repo`）和这次要说的事：PR 读本地分支相对上游的提交和 diff，issue 读用户描述和复现材料。完成判据：能用一句话说出改了什么或坏了什么。
2. 读上游规矩：用 `gh api repos/<owner>/<repo>/contents/<dir> -q '.[].name'` 列出根目录、`.github/`、`.github/ISSUE_TEMPLATE/`、`docs/`，按文件名不区分大小写找 contributing、agents.md、issue 和 pull_request 模板（如 uniffi-rs 的是 `docs/contributing.md`），再读这些文件；`gh pr list -R <owner>/<repo> --state merged -L 10 --json title,body,commits` 看已合并 PR 的标题、描述和提交格式，以及有没有 `Signed-off-by`；在这些文件里找对 AI 参与的要求。完成判据：交给用户一份和这次改动相关的规矩清单，每条注明出自哪个文件第几行；上游没有贡献指南时明说"上游无指南"，改按已合并 PR 的多数写法。
3. 写草稿：按 style.md 的「适用顺序」写，存到 `~/.cache/repo-kit/drafts/<owner>-<repo>-<issue|pr>-<YYYYmmdd-HHMMSS>.md`。PR 还要逐个核对本次提交的标题格式是否符合上游，列出不符的提交。完成判据：上游模板的每个字段都有内容或写明不适用。
4. 检查：`bin/check <草稿>`。退出码 1 时停下，告诉用户哪一行有问题，不给发送命令。完成判据：输出"check: 通过"。
5. 交付：给出草稿路径、正文、规矩清单，以及一条待确认的命令（`gh issue create -R <owner>/<repo> --title "…" --body-file <草稿>` 或 `gh pr create -R <owner>/<repo> --head <fork>:<branch> --title "…" --body-file <草稿>`）。用户说"发"才执行这一条，执行后给出链接。

## 跟进上游未结项

1. 运行 `bin/status`。退出码 1 表示 gh 不可用（未登录、令牌无效、被限流），把报错原样告诉用户，不拼凑结果。
2. 交付表格：在等你的排在前面。"在等谁"按最后一条人工回复判断，机器人评论不算；最后一条是要求修改的评审时注明。
3. 用户要回复某一条时，读这条的完整讨论，按「给上游提 issue 或 PR」的第 3～5 步写回复草稿，命令用 `gh issue comment` 或 `gh pr comment`。

## 体检和补齐自己的公开仓

1. 运行 `bin/audit`：列出公开、原创、未归档仓的社区健康度和缺项。退出码 1 的处理同上。
2. 问用户补哪些仓的哪些项。完成判据：拿到明确的清单。
3. 文件类缺项（中文 README、CONTRIBUTING、issue 和 PR 模板、行为准则、LICENSE）：在用户本地的检出里写（通常在 `~/Workspace/self/<仓名>`；没有检出就告诉用户），按 style.md，写完跑 `bin/check`，不提交。README 要演示时交给 demo-reel skill 录制。
4. 设置类缺项（简介、topics、主页）：列出 `gh repo edit <owner>/<repo> --description "…" --add-topic … --homepage …` 命令，逐条等用户确认后执行。自定义社交预览图只能在仓库网页的 Settings 里上传，告诉用户位置。
5. 交付：每个仓改了哪些文件（未提交）、哪些命令已执行、哪些还等用户处理。

## 给自己的仓写 PR 描述和提交信息

按 style.md 写；提交信息的 type 只用 feat、fix、refactor、docs、style、test、chore、perf，不加 AI 署名尾注。写好跑 `bin/check`。提交和推送等用户说了再做。
