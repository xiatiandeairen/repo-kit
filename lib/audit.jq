# Input: [{repo, gql: <Repository node>, profile: <REST community/profile>}]
# Output: one row per repo with health and the list of missing storefront items, most gaps first.

def has_demo:
  (. // "") | test("!\\[[^\\]]*\\]\\(|<img\\b|<video\\b|\\.(gif|mp4|mov|webm)\\b|user-attachments/assets|youtube\\.com|youtu\\.be"; "i");

def present(f): if f then [] else null end;

map(
  .gql as $g | .profile as $p | ($p.files // {}) as $f
  | {
      repo,
      health: ($p.health_percentage // null),
      missing: [
        (if (($g.description // "") | length) == 0 then "简介" else empty end),
        (if (($g.repositoryTopics.nodes // []) | length) == 0 then "topics" else empty end),
        (if (($g.homepageUrl // "") | length) == 0 then "主页" else empty end),
        (if ($g.usesCustomOpenGraphImage // false) | not then "自定义预览图" else empty end),
        (if $f.readme == null then "README" else empty end),
        (if $g.zh == null then "中文 README" else empty end),
        (if ($g.readme.text | has_demo) | not then "演示" else empty end),
        (if $f.license == null then "LICENSE" else empty end),
        (if $f.contributing == null then "贡献指南" else empty end),
        (if $f.issue_template == null then "issue 模板" else empty end),
        (if $f.pull_request_template == null then "PR 模板" else empty end),
        (if $f.code_of_conduct == null then "行为准则" else empty end)
      ]
    }
)
| sort_by(-(.missing | length), .repo)
