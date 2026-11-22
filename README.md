# repo-kit

个人用的 Claude Code skill：处理 GitHub 上代码之外的文字和流程——给上游提 issue 和 PR 前读规矩、写草稿，查我在上游的未结项，体检和补齐自己公开仓的门面。

- 安装：`ln -s ~/Workspace/self/repo-kit ~/.claude/skills/repo-kit`。
- 依赖：`gh`（已登录）、`jq`、`gitleaks`。
- 测试：`tests/run`（离线，用 `tests/fixtures/` 里录好的 GitHub 返回）。
- 验收场景和最近一次结果：[evals/scenarios.md](evals/scenarios.md)、[docs/validation.md](docs/validation.md)；改 SKILL.md 或 style.md 后按场景重跑。
- 设计依据：[方案](https://claude.ai/artifact/5Gzv9cVB8KebPaxoZbVwbT)、[对齐卡](https://claude.ai/artifact/KDC2uEjJkz87Vm2Hm4qePe)。
