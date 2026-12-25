<div align="center">

# repo-kit

**A Claude Code skill for the GitHub work around your code, not the code itself.**

Upstream issues, PRs and review replies written to each project's own rules, a table of what is still open and who it waits on,<br>
storefront checks for your public repos, release notes and a keep / archive / delete inventory. Nothing is sent until you say so.

[![Claude Code skill](https://img.shields.io/badge/Claude%20Code-skill-d97757)](#install)
[![Requires gh](https://img.shields.io/badge/requires-gh%20%2B%20jq-24292f?logo=github)](#install)
[![Tests](https://img.shields.io/badge/tests-offline-brightgreen)](#contributing)
[![Skill language](https://img.shields.io/badge/skill%20text-Chinese-red)](SKILL.md)
[![License](https://img.shields.io/badge/license-MIT%20%2F%20Apache--2.0-blue)](#license)

English · [简体中文](README.zh-CN.md)

[Quick start](#quick-start) · [Usage](#usage) · [What it runs](#what-it-runs) · [Skill](SKILL.md) · [Writing rules](style.md)

</div>

<br>

Real output of `bin/audit`, trimmed to three of the 17 rows:

```console
$ bin/audit
账号 xiatiandeairen 的公开原创仓（未归档）：17 个，缺项多的排在前面

| 仓库 | 健康度 | 缺 |
| --- | --- | --- |
| repo-kit | 28% | topics、主页、自定义预览图、中文 README、演示、LICENSE、贡献指南、issue 模板、PR 模板、行为准则 |
| knowledge-base | 28% | topics、主页、自定义预览图、演示、LICENSE、贡献指南、issue 模板、PR 模板、行为准则 |
| agent-quay | 42% | topics、主页、自定义预览图、贡献指南、issue 模板、PR 模板、行为准则 |
```

<sub>No recorded demo yet. Output is in Chinese: "17 public original repos (not archived), most gaps first", columns are repo, community health, missing items.</sub>

## Contents

- [Why repo-kit](#why-repo-kit)
- [Quick start](#quick-start)
- [Install](#install)
- [Usage](#usage)
- [What it runs](#what-it-runs)
- [Contributing](#contributing)
- [License](#license)

## Why repo-kit

Writing code is the part agents already do well. The rest of open-source work is text and follow-up: a PR description that matches an upstream template you have never read, a bug report that accidentally pastes a token or a local path, PRs scattered across projects with no idea who each one is waiting on, public repos with no README in the second language and no LICENSE, and a pile of forks you can't safely delete because some hold unmerged work.

| Problem | What repo-kit does |
| --- | --- |
| Every upstream has its own template, commit format, `Signed-off-by` rule or AI disclosure | Reads the upstream's contributing guide, AGENTS.md and templates, plus its last 10 merged PRs, and writes the issue, PR or review reply in that shape |
| Drafts leak credentials, local paths or work context; cited lines don't match | Before you see a preview, it checks the draft: no live credentials (scanned with gitleaks when installed), nothing about your machine or employer, commits visible upstream and `file:line` matching the current commit |
| Open PRs and issues across projects; you don't know who is blocking | `bin/status` lists them with who each waits on (last human reply, bots ignored), CI state, and related items: cross-references and other PRs changing the same files |
| Public repos are missing README halves, templates, LICENSE, topics | `bin/audit` lists the gaps per repo; the agent writes the files in your local checkout and gives `gh repo edit` commands for settings |
| Release notes are a dump of commit messages | Notes contain only changes users can feel, grouped the Keep a Changelog way (Added, Changed, Removed, Fixed, …), and are handed to the repo's own release command |
| Too many repos and forks; deleting one might lose work | `bin/inventory` finds your own work in each fork (open PRs, branches with commits upstream lacks) and never marks those forks deletable |

repo-kit does not write code or fix bugs. Anything visible to others (issue, PR, comment, release, settings change, archive, delete) is shown as a preview or a command and runs only when you say "send" (发) for that one item.

## Quick start

```sh
git clone https://github.com/xiatiandeairen/repo-kit.git
ln -s "$PWD/repo-kit" ~/.claude/skills/repo-kit
gh auth status   # gh must be logged in
```

Then in Claude Code:

```text
/repo-kit what of mine is still open upstream?
```

The agent runs `bin/status` and replies with a table of your open items, the ones waiting on you first.

## Install

Requirements:

- [Claude Code](https://docs.claude.com/en/docs/claude-code) (the skill sets `disable-model-invocation: true`, so it loads only when you type `/repo-kit`)
- [`gh`](https://cli.github.com/), logged in, and [`jq`](https://jqlang.github.io/jq/)
- [`gitleaks`](https://github.com/gitleaks/gitleaks), optional: when installed, drafts are scanned for credentials before you see them

```sh
git clone https://github.com/xiatiandeairen/repo-kit.git
ln -s "$PWD/repo-kit" ~/.claude/skills/repo-kit
```

The repository root is the skill directory. The skill instructions ([`SKILL.md`](SKILL.md)) and the writing rules ([`style.md`](style.md)) are written in Chinese, and the scripts print Chinese tables; text meant for upstream projects is written in English unless the project mainly uses another language.

## Usage

Start every request with `/repo-kit`:

| You say | What you get |
| --- | --- |
| `/repo-kit open a PR to <owner>/<repo> for this branch` | A preview: where it goes, the title, the body as it will be posted, and one extra line only if something needs your call (AI disclosure, `Signed-off-by`, unpushed commit) |
| `/repo-kit file a bug in <owner>/<repo>: …` | An issue preview with steps, expected, actual and versions, in the upstream's template |
| `/repo-kit reply to the review on <owner>/<repo>#<n>` | A reply that answers each point in order, with commit ids and `file:line` checked against upstream |
| `/repo-kit what's still open` | A table from `bin/status`: who each item waits on, why, related items with a one-line conclusion each, links |
| `/repo-kit audit my public repos` | The `bin/audit` gap table; after you pick repos and items, files written in your local checkouts (not committed) and `gh repo edit` commands for settings |
| `/repo-kit write the next release for <repo>` | Version and why (semver from commits since the last tag), release notes, and the repo's own release command with its dry-run output |
| `/repo-kit inventory my repos` | A keep / archive / make private / delete suggestion per repo; then one command per chosen repo with its cost, run only when you say which one |

After a preview, say "send" (发) to post it; the agent runs `gh issue create`, `gh pr create` or `gh pr comment` with the draft and returns the link.

### Scripts

The three scripts are read-only and can be run on their own:

```sh
bin/status            # open items: yours upstream, plus others' in your repos
bin/audit             # community-health gaps of your public, original, non-archived repos
bin/inventory         # every repo you own, with facts for keep / archive / delete (about 2 minutes)
bin/status --json     # each script takes --json for machine-readable rows
```

A real `bin/status` run, trimmed to one of its three rows:

```console
$ bin/status
账号 xiatiandeairen 的未结项：你在别人仓里提的，加上别人在你仓里提的，共 3 条（等你的排在前面）

| 在等谁 | 类型 | 仓库 | 标题 | CI | 依据 | 相关 | 更新 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 对方 | PR | swiftlang/swift-build | [[Caching] Re-enable the Swift prefixMapping test and cover packages compiling from WORKSPACE_DIR](https://github.com/swiftlang/swift-build/pull/1995) | — | 还没有人回复 | — | 2026-11-17 |
```

Columns: waiting on (you / them), kind, repo, title, CI, reason ("no one has replied yet"), related, updated.

| Exit code | Meaning | Next step |
| --- | --- | --- |
| 0 | Table printed | Read it |
| 1 | `gh` could not answer (not logged in, invalid token, rate limited); nothing is printed to stdout, so a partial table never appears | Fix `gh auth` and rerun; the error is on stderr |

Known limit: a fork branch whose commits use an email not linked to your GitHub account is not recognized as yours by `bin/inventory`. Check the branch list on the web before deleting such a fork.

## What it runs

- `bin/status`, `bin/audit`, `bin/inventory`: read-only `gh api` GraphQL and REST queries against GitHub, processed with `jq` (`lib/*.jq`). They never change a repo.
- While drafting: read-only `gh api`, `gh pr list` and `gh search` calls to read upstream rules and related items; drafts are saved under `~/.cache/repo-kit/drafts/`.
- Only after you say "send" for that item: `gh issue create`, `gh pr create`, `gh pr comment`, `gh release create` or the repo's own release command, `gh repo edit`, `gh repo archive`, `gh repo delete`.

All network traffic goes to GitHub through your own `gh` login; repo-kit sends no telemetry.

## Contributing

- Run `tests/run` before sending a change. It is offline: it feeds recorded GitHub responses from `tests/fixtures/` to the jq logic and checks that every rule in `style.md` cites a source.
- Acceptance scenarios are in [`evals/scenarios.md`](evals/scenarios.md) and the latest results in [`docs/validation.md`](docs/validation.md); after changing `SKILL.md` or `style.md`, rerun the related scenarios.

## License

Licensed under either of [Apache License, Version 2.0](LICENSE-APACHE) or [MIT license](LICENSE-MIT) at your option.
