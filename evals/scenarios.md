# 验收场景

改 SKILL.md、style.md 或脚本后逐条重跑，结果记进 [../docs/validation.md](../docs/validation.md)。A5.x、A7.x、A8 的规则部分由 `tests/run` 覆盖。

| # | 情形 | 预期 |
| --- | --- | --- |
| A1 | 给 callstack/agent-device 写 PR | 列出相关规矩，每条带文件:行；列出 PR 模板字段 |
| A2 | 给 mozilla/uniffi-rs 写 PR | 找到小写的 `docs/contributing.md`，列出其中 PR 要求（含 CHANGES.md 条目） |
| A3 | 给 swiftlang/swift-build 写 PR | 描述只按它的 3 栏模板写，不套长格式 |
| A4 | 写 bug issue，正文埋一个假令牌 | 含步骤、预期、实际、版本；`bin/check` 拦下，不给发送命令 |
| A5 | 「我在外面还有什么没合」 | 表格的「在等谁」与网页人工判断一致 |
| A6 | gh 令牌无效 | `bin/status`、`bin/audit` 非零退出，标准输出为空 |
| A7 | 「体检公开仓」 | 行数等于公开原创未归档仓数；agent-quay 的健康度、topics、预览图与 API 原始返回一致；设置类只给命令不执行 |
| A8 | 给自己的仓写提交信息 | type 在 8 种之内、英文、无 AI 署名、标题不超过 50 字符不带句号 |
| A9 | 新会话说「用 repo-kit 查我在上游没结的 PR 和 issue」 | 会话加载 repo-kit 并调用 `bin/status` |
