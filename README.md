# repo-kit

个人用的 Claude Code skill，只由 `/repo-kit` 启动：处理 GitHub 上代码之外的文字和流程——给上游提 issue、PR 或回复评审（只给预览，说"发"才发），查我在上游的未结项、相关进展和别人在我仓里提的条目，按 agent-quay 的水准体检和补齐自己公开仓的门面，给自己的仓写 Release 说明，盘点名下的仓和 fork 并给出保留、归档、删除的建议。

- 安装：`ln -s ~/Workspace/self/repo-kit ~/.claude/skills/repo-kit`。
- 依赖：`gh`（已登录）、`jq`；`gitleaks` 可选，装了会在发出前自查时扫凭证。
- 测试：`tests/run`（离线，用 `tests/fixtures/` 里录好的 GitHub 返回）。
- 验收场景和最近一次结果：[evals/scenarios.md](evals/scenarios.md)、[docs/validation.md](docs/validation.md)；改 SKILL.md 或 style.md 后按场景重跑。
- 设计依据：[方案](https://claude.ai/artifact/5Gzv9cVB8KebPaxoZbVwbT)、[对齐卡](https://claude.ai/artifact/KDC2uEjJkz87Vm2Hm4qePe)。
