# Input: {"me": "<login>", "items": [<PullRequest or Issue node from GraphQL search>],
#         "peers": {"<owner/repo>": [<other PullRequest nodes with files>]}}
# Output: one row object per open item, with who it waits on and what else upstream touches
# the same thing. Items: mine in other people's repos, and ones other people (not bots)
# opened in my repos ("incoming").

def is_bot: (.author.__typename // "") == "Bot" or ((.author.login // "") | endswith("[bot]"));

# Last activity by a human, from comments and submitted reviews. Bots (CLA, CI) are skipped
# because their comments say nothing about whose turn it is.
# reviewDecision is not used: it stays CHANGES_REQUESTED after you reply, until the reviewer
# reviews again, so it cannot tell whether the request is still unanswered.
def last_human:
  [ ((.comments.nodes // [])[] | {who: .author.login, at: .createdAt, bot: is_bot, state: null}),
    ((.reviews.nodes // [])[] | select(.submittedAt != null) | {who: .author.login, at: .submittedAt, bot: is_bot, state}) ]
  | map(select(.bot | not)) | sort_by(.at) | last;

# An incoming item with no human reply yet waits on me: the author is waiting for an answer.
def waiting($me; $incoming):
  (last_human) as $l
  | if $l == null then (if $incoming then {on: "你", why: "别人提的，你还没回复"} else {on: "对方", why: "还没有人回复"} end)
    elif $l.who == $me then {on: "对方", why: "最后一条人工回复是你"}
    elif $l.state == "CHANGES_REQUESTED" then {on: "你", why: "\($l.who) 要求修改，你还没回复"}
    else {on: "你", why: "最后一条人工回复来自 \($l.who)"} end;

def ci: (.commits.nodes[0].commit.statusCheckRollup.state // null);

def state_zh: {"OPEN": "开着", "CLOSED": "已关闭", "MERGED": "已合并"}[.] // .;
def ref($repo): if .repository.nameWithOwner == $repo or .repository == null then "#\(.number)" else "\(.repository.nameWithOwner)#\(.number)" end;

# Issues and PRs by other people that link to this item. My own links are left out:
# they say nothing new.
def xrefs($me):
  .repository.nameWithOwner as $repo
  | [ (.timelineItems.nodes // [])[] | .source
      | select(. != null and .number != null and (.author.login // "") != $me)
      | {ref: ref($repo), url,
         why: "引用了这条（\(if .__typename == "PullRequest" then "PR" else "issue" end)\(.state | state_zh)）"} ];

# Other PRs in the same repo that change files my PR changes: still open, or merged after
# mine was opened (the change may already be upstream, or mine now conflicts).
# Hub files that many PRs touch (CLI help, index exports, changelogs) say nothing about
# overlap, so a file changed by 3 or more of those PRs is not counted. Top 5 by shared files.
def overlaps($peers):
  if .__typename != "PullRequest" then [] else
    . as $mine
    | ([ ($peers[$mine.repository.nameWithOwner] // [])[]
         | select(.number != null and .number != $mine.number)
         | select(.state == "OPEN" or (.mergedAt != null and .mergedAt > $mine.createdAt)) ]
       | unique_by(.number)) as $cands
    | ([ $cands[] | [ (.files.nodes // [])[].path ] | unique[] ]
        | group_by(.) | map(select(length >= 3) | .[0])) as $hub
    | [ ($mine.files.nodes // [])[].path | select(. as $x | $hub | index($x) | not) ] as $mf
    | [ $cands[]
        | ([ (.files.nodes // [])[].path ] as $pf | [ $mf[] | select(. as $x | $pf | index($x)) ] | length) as $n
        | select($n > 0)
        | {ref: "#\(.number)", url, n: $n,
           why: "\(if .state == "MERGED" then "你开 PR 后已合并" else "开着" end)，和你同改 \($n) 个文件"} ]
    | sort_by(-.n) | .[0:5] | map(del(.n))
  end;

.me as $me
| (.peers // {}) as $peers
| .items
| map(. + {incoming: (.repository.owner.login == $me and (.author.login // $me) != $me)})
| map(select(.repository.owner.login != $me or (.incoming and (is_bot | not))))
| map(.incoming as $in | {
    kind: ((if .__typename == "PullRequest" then "PR" else "issue" end) + (if $in then "（别人提的）" else "" end)),
    incoming: $in,
    repo: .repository.nameWithOwner,
    number,
    title,
    url,
    draft: (.isDraft // false),
    ci: ci,
    updated: .updatedAt[0:10],
    waiting: waiting($me; $in),
    related: ((xrefs($me) + overlaps($peers)) as $a
      | [ range($a | length) as $i | $a[$i] | .url as $u | select([ $a[0:$i][].url ] | index($u) | not) ])
  })
| sort_by(.waiting.on != "你", .updated)
