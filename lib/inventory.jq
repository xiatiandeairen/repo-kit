# Input: {me, now, repos: [<Repository node>], open_prs: [{head, branch, number, url, base}],
#         branches: {"<fork name>": [{name, prs: [{number, state, url}], ahead: <int|null>}]}}
#   branches lists only my branches (tip commit mine) in forks I pushed to after forking;
#   ahead is the commit count upstream lacks, filled only for branches with no open or merged PR.
# Output: one row per repo with facts for the keep / archive / private / delete decision.
# For a fork, "mine" lists the work that would be lost by deleting it; deletable only when empty.

# A repo not pushed for a year counts as inactive. Assumption: change the 365 after a first look.
def inactive($now): ((($now | fromdateiso8601) - (.pushedAt | fromdateiso8601)) / 86400) > 365;

.me as $me | .now as $now | .open_prs as $open | .branches as $branches
| .repos
| map(
    . as $r
    | {repo: .name, visibility: (.visibility | ascii_downcase), archived: .isArchived, fork: .isFork,
       pushed: .pushedAt[0:10], stars: .stargazerCount, forks: .forkCount, releases: .releases.totalCount,
       description: .description, inactive: inactive($now)}
    + if .isFork | not then {} else
        ("\($me)/\($r.name)") as $full
        | ([ $open[] | select(.head == $full) | "开着的 PR \(.base)#\(.number)" ]) as $prs
        | ([ ($branches[$r.name] // [])[]
             | select(any(.prs[]; .state == "MERGED") | not)
             | if any(.prs[]; .state == "OPEN") then empty
               elif .ahead == null then "分支 \(.name)（无法和上游比较，按有独有提交算）"
               elif .ahead > 0 then "分支 \(.name) 有 \(.ahead) 个上游没有的提交"
               else empty end ]) as $unique
        | {parent: ($r.parent.nameWithOwner // "—"), mine: ($prs + $unique)}
        | . + {deletable: ((.mine | length) == 0)}
      end
  )
| sort_by(.fork, (if .fork then (if .deletable then 0 else 1 end) else (if .inactive then 0 else 1 end) end), .repo)
