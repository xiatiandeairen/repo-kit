# repo-kit

处理 GitHub 上代码之外的事的 skill（给上游提 issue / PR、跟进未结项、发版、盘点和体检自己的仓），仓库根目录就是 skill 目录。权威文档：[SKILL.md](SKILL.md)（各流程）、[style.md](style.md)（写法规范）、[evals/scenarios.md](evals/scenarios.md)（验收场景）、[README.zh-CN.md](README.zh-CN.md)（给人看的介绍和安装）。

## 完成标准

`tests/run` 全部 ok（退出码 0）才算完成。改了 SKILL.md、style.md 或 `bin/`、`lib/` 时，另按 evals/scenarios.md 重跑相关场景，结果记进 [docs/validation.md](docs/validation.md)。

## 硬约束

- style.md 每条规则后标方括号出处，出处列在文末「出处」一节（由 `tests/run` 的 S1 兜底）。
- `bin/` 下的脚本只读；gh 答不上来（未登录、令牌无效、限流）时退出 1、标准输出为空，不出半张表（无检查，场景 A6 手动验证）。

## 先问人

- 改 SKILL.md 或 style.md：先复制一份改前的版本，改完重跑至少 2 条相关场景对比；skill 按 README 的安装方式把整个仓库经软链装进 `~/.claude/skills/repo-kit`，合入 main 即对所有会话生效。
- 任何会写到 GitHub 的动作，包括跑场景时：发 issue、开 PR、发评论、发版、改仓库设置、归档、改可见性、删仓。场景里只跑到预览为止。

## 做什么读什么

| 任务 | 读 |
| --- | --- |
| 改某个流程（提 issue / PR、跟进、发版、盘点、体检） | SKILL.md 对应一节 |
| 改写法规则 | style.md |
| 改「在等谁」「相关」、体检缺项、fork 能不能删的判断 | `lib/*.jq`，用例在 `tests/run` 和 `tests/fixtures/` |
| 改向 GitHub 取哪些数据 | `bin/status`、`bin/audit`、`bin/inventory` |
| 加或改验收场景、看上次验收结果 | evals/scenarios.md、docs/validation.md |
| 改 README | README.md、README.zh-CN.md 两份一起改，按 style.md「README」一节 |

## 坑

- `tests/run` 只把 `tests/fixtures/` 里录好的返回喂给 `lib/*.jq`：改了 `bin/` 里的 gh 查询，离线测试照样全过；用真实账号跑一次改过的脚本（只读），对照输出再下结论。
