# repo-kit

处理 GitHub 上代码之外的事的 skill（给上游提 issue / PR、跟进未结项、发版、盘点和体检自己的仓），仓库根目录就是 skill 目录。

## 职责范围

GitHub 上代码之外的事归这里，交出的是预览、表格和待确认的命令；写代码和未经同意的对外动作不归。

- 负责：
  - 给上游提 issue、PR 或回复评审的预览
  - 跟进我在上游的未结项，以及别人在我仓里提的 issue 和 PR
  - 自己仓的 Release 说明和发版预览
  - 盘点名下的仓和 fork，体检公开仓缺什么
- 不负责：
  - 写代码修 bug：归写代码的 agent
  - 发 issue、开 PR、发评论、改仓库设置、删仓：归用户决定，当次说"发"或"执行"才做那一条
  - 发版的具体步骤：归仓库自己的发版命令，这里只把说明传给它

## 完成标准

`tests/run` 全部 ok（退出码 0）才算完成。改了 SKILL.md、style.md 或 `bin/`、`lib/` 时，另按 evals/scenarios.md 重跑相关场景，结果记到它开头写的位置。

## 硬约束

- style.md 每条规则后标方括号出处，出处列在文末「出处」一节（由 `tests/run` 的 S1 兜底）。
- `bin/` 下的脚本只读；gh 答不上来（未登录、令牌无效、限流）时退出 1、标准输出为空，不出半张表（无检查，场景 A6 手动验证）。
- 两种语言的 README 一起改，按 style.md「README」一节写（无检查）。

## 先问人

- 改 SKILL.md 或 style.md：先复制一份改前的版本，改完重跑至少 2 条相关场景对比；整个仓库经软链装进 `~/.claude/skills/repo-kit`，合入 main 即对所有会话生效。
- 任何会写到 GitHub 的动作，包括跑场景时：发 issue、开 PR、发评论、发版、改仓库设置、归档、改可见性、删仓。场景里只跑到预览为止。

## 做什么读什么

| 任务 | 读 |
| --- | --- |
| 改某个流程（提 issue / PR、跟进、发版、盘点、体检） | SKILL.md 对应一节 |
| 改写法规则 | style.md |
| 改「在等谁」「相关」、体检缺项、fork 能不能删的判断 | `lib/*.jq`，用例在 `tests/run` 和 `tests/fixtures/` |
| 改向 GitHub 取哪些数据 | `bin/status`、`bin/audit`、`bin/inventory` |
| 加或改验收场景 | evals/scenarios.md |

## 坑

- `tests/run` 只把 `tests/fixtures/` 里录好的返回喂给 `lib/*.jq`：改了 `bin/` 里的 gh 查询，离线测试照样全过；用真实账号跑一次改过的脚本（只读），对照输出再下结论。
