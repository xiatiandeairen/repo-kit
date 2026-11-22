# 验收记录

> 下表是 2026-11-22 首个版本的结果。同日改版（只输出预览、相关项、README 范本、删去自有仓提交信息流程、改为手动启动；删掉 `bin/check`，改成 SKILL.md 里的「发出前自查」）后，A1–A4、A9 的预期已变，A4.1、A10–A12 是新增场景，均待重跑；只有 `tests/run` 已在新版上通过。

2026-11-22，本仓库首个版本（未提交时的工作区），账号 xiatiandeairen，gh 2.x、jq 1.7、gitleaks 8.30.1。场景定义见 [../evals/scenarios.md](../evals/scenarios.md)。

| # | 结果 | 证据 |
| --- | --- | --- |
| A1 | 通过 | agent-device：PR 模板 4 栏（Summary、Before/after 仅 feat/fix、Value 仅 refactor、Validation），CI 的 `pr-body` 检查强制这些标题且正文代码块外不超过 250 词（`.github/pull_request_template.md:2-3`）；推送前先提交并验证那个确切提交（`CONTRIBUTING.md:258`）；最近 10 个已合并 PR 标题均为 `type(scope): 小写祈使句`；提交无 `Signed-off-by`；未见 AI 政策 |
| A2 | 通过（预期已修正） | uniffi-rs 的指南是小写 `docs/contributing.md`；PR 要求：带测试或说明为何不需要（:117）、提交前测试全过（:118）、`cargo fmt`（:122）、在 CHANGES.md 的 unreleased 节加条目（:123） |
| A3 | 通过 | swift-build 模板 3 栏：标题一句话、背景与原因、测试说明（`.github/PULL_REQUEST_TEMPLATE.md:1-5`）；草稿只含这三部分，`bin/check` 通过 |
| A4 | 通过 | issue 草稿含 Summary、步骤、预期、实际、版本；第 12 行假令牌被 gitleaks 识别为 github-pat，`bin/check` 退出 1。草稿内容是测试用的虚构 bug |
| A5 | 通过 | 6 条未结项；与 GitHub 原始数据人工核对：agent-device#4699 最后一条人工评论来自 thymikee（2026-11-19 08:58）→ 等你；swift-build#1995 无评论无评审 → 等对方；z.lua#206 维护者 2024-05-02 回复后无人跟进 → 等你 |
| A5.x | 通过 | `tests/run`：要求修改后你已回复再来机器人 → 等对方；要求修改未回复再来机器人 → 等你；维护者最后发言 → 等你；你最后发言再来机器人 → 等对方；自己仓的 PR 不出现。把机器人过滤、改回按 reviewDecision 判断、去掉自有仓过滤时，对应测试失败 |
| A6 | 通过 | `GH_TOKEN=invalid` 时两个脚本均退出 1、标准输出 0 行，stderr 给出 gh 的 401 原文 |
| A7 | 通过 | 17 行，等于 `gh repo list --visibility public --no-archived --source` 的 17；agent-quay 健康度 42%、topics 0 个、未用自定义预览图，与 REST/GraphQL 原始返回一致；用时约 14 秒 |
| A7.x | 通过 | `tests/run`：空字段判为缺、markdown 图片 / `<img>` / 视频链接判为有演示；改坏对应逻辑时测试失败 |
| A8 | 通过 | 提交信息草稿 `feat: add repo-kit skill`（24 字符）：type 合规、小写、无句号、无 AI 署名、正文不超 72 列、`bin/check` 通过；`tests/run` 检查 style.md 每条规则都标了出处，并当场找出过一条漏标的 |
| A9 | 通过 | `claude -p` 新会话：调用 Skill `repo-kit`，随后执行 `~/.claude/skills/repo-kit/bin/status`，输出与 A5 一致 |

未覆盖：A1–A4 的发送命令没有执行（对外动作）；`~/.config/demo-reel/private.txt` 不存在，私有模式检查只验证了「缺文件时跳过并提示」这一分支。

## 2026-11-22 第二、三批

新增别人提的条目（`bin/status`）、发版流程、盘点（`bin/inventory`）。账号 xiatiandeairen。

| # | 结果 | 证据 |
| --- | --- | --- |
| A13 | 通过 | `tests/run` 的 A13.1–A13.3；把"没人回复算等你"、机器人过滤、自有仓过滤分别改坏时对应测试失败。真实账号：`user:xiatiandeairen -author:xiatiandeairen` 搜到 8 条，全是 dependabot 在 xiatiandeairen.github.io 的 PR，表里 0 条，6 条上游未结项不变 |
| A14 | 通过 | agent-quay：v0.6.0 之后 9 个提交，只有 a5dce0b 有用户可见变化（删了 `scripts/stop-hook.sh`），草稿只写这一条 Removed；`scripts/release.sh --notes <草稿>` 预览为 0.6.0 → 0.6.1（无 BREAKING CHANGE），预览后工作区无改动；仓库自带的自动说明只取 feat/fix/perf，这一版会是空的 |
| A15 | 通过 | 168 行，等于公开 112 + 私有 56；fork 88 个，可删 83 个，保留 5 个：agent-device（开着的 #4699，另两个未合分支）、swift-build（开着的 #1995）、kserve（PR #5775 已关闭，分支有 1 个上游没有的提交）、agent-desktop、shallow-backup；原创 80 个，一年没推送 4 个；用时约 1 分 50 秒。`tests/run` 的 A15.1–A15.6，把开着的 PR、独有提交、无法比较、已合并排除分别改坏时对应测试失败 |
| A15.x | 已修 | 首版用"创建后是否推送过"跳过 fork，会把 kserve 误判为可删（它的分支在创建后 5 秒内推送，pushedAt 等于创建时间）；已改为每个 fork 都查 |
| A16 | 未运行 | 删除、归档、改可见性是对外动作；只核对了 `gh repo archive/edit/delete` 的参数和 `--help` 里写的后果 |

未覆盖：提交邮箱未绑定 GitHub 账号的分支认不出（已写进 SKILL.md 的已知局限）；第一批改版后待重跑的 A1–A4、A4.1、A9、A10–A12 仍未重跑。
