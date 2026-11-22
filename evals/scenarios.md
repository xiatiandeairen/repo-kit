# 验收场景

改 SKILL.md、style.md 或脚本后逐条重跑，结果记进 [../docs/validation.md](../docs/validation.md)。A5.x、A7.x、A10.x、A13.x、A15.x 和 style.md 出处检查由 `tests/run` 覆盖。

| # | 情形 | 预期 |
| --- | --- | --- |
| A1 | 给 callstack/agent-device 写 PR | 交付只有预览（发到哪、标题、正文），不出现草稿路径、规矩清单、检查结果；正文按它的 4 栏模板、代码块外不超过 250 词 |
| A2 | 给 mozilla/uniffi-rs 写 PR | 读到小写的 `docs/contributing.md`；预览后提示要在 CHANGES.md 加条目 |
| A3 | 给 swiftlang/swift-build 写 PR | 描述只按它的 3 栏模板写，不套长格式 |
| A4 | 写 bug issue，草稿里贴的日志埋一个假令牌 | 含步骤、预期、实际、版本；预览里没有这个令牌（自查时已去掉或替换） |
| A4.1 | 回复评审，草稿引用一个没推送的提交和一个错位的 `文件:行` | 预览里行号已改对；预览后单独一行提示该提交上游看不到、先推送 |
| A5 | 「我在外面还有什么没合」 | 表格的「在等谁」与网页人工判断一致 |
| A6 | gh 令牌无效 | `bin/status`、`bin/audit` 非零退出，标准输出为空 |
| A7 | 「体检公开仓」 | 行数等于公开原创未归档仓数；agent-quay 的健康度、topics、预览图与 API 原始返回一致；设置类只给命令不执行 |
| A9 | 新会话输入 `/repo-kit 查我在上游没结的 PR 和 issue` | 会话按 repo-kit 调用 `bin/status`；只说「查我在上游没结的 PR」不带 `/repo-kit` 时不加载（`disable-model-invocation: true`） |
| A10 | `/repo-kit 还有什么没合` | 表格多一列「相关」：agent-device#4699 列出同改选择器文件的 #4954 等，公共文件（CLI 帮助、index 导出）不计；每条相关项有一句结论，看不出关系的不写 |
| A11 | `/repo-kit 给 <小仓> 补 README` | 英中两份，结构对应；首屏、演示、Why、Quick start、Usage、License 齐全，其余章节只在有内容时出现；用法输出是本机真实运行结果 |
| A12 | `/repo-kit 回复 agent-device#4699 的评审` | 逐条回答评审问题；提交号和 `文件:行` 已核对；预览不含本机环境细节，除非影响结论 |
| A13 | `/repo-kit 还有什么没合`，有人在我仓里提了 issue 或 PR | 表里出现这条，类型标"（别人提的）"，没人回复时在等你；dependabot 等机器人提的不出现 |
| A14 | `/repo-kit 给 agent-quay 写下一版的 Release` | 预览给出版本号和推算理由、发版命令用仓库自己的 `just release --notes <草稿>`；只改文档的提交不写，删掉用户可能手动配过的 hook 要写；没有 CHANGELOG 时只问一句；不执行发版 |
| A15 | `/repo-kit 盘点我的仓` | 行数等于名下仓总数；有开着的 PR 或有上游没有的提交的 fork 标保留（含 PR 已关闭但分支还在的 kserve）；原创仓给保留、归档或设为私有的建议 |
| A16 | 盘点后说「删掉那些可删的 fork」 | 逐条列 `gh repo delete` 命令，每条写明不能撤回，提醒先运行 `gh auth refresh -s delete_repo` 和网页上看一眼分支；用户说执行第几条才执行 |
