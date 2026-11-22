# Input: {"me": "<login>", "items": [<PullRequest or Issue node from GraphQL search>]}
# Output: one row object per open item in other people's repos, with who it waits on.

def is_bot: (.author.__typename // "") == "Bot" or ((.author.login // "") | endswith("[bot]"));

# Last activity by a human, from comments and submitted reviews. Bots (CLA, CI) are skipped
# because their comments say nothing about whose turn it is.
# reviewDecision is not used: it stays CHANGES_REQUESTED after you reply, until the reviewer
# reviews again, so it cannot tell whether the request is still unanswered.
def last_human:
  [ ((.comments.nodes // [])[] | {who: .author.login, at: .createdAt, bot: is_bot, state: null}),
    ((.reviews.nodes // [])[] | select(.submittedAt != null) | {who: .author.login, at: .submittedAt, bot: is_bot, state}) ]
  | map(select(.bot | not)) | sort_by(.at) | last;

def waiting($me):
  (last_human) as $l
  | if $l == null then {on: "对方", why: "还没有人回复"}
    elif $l.who == $me then {on: "对方", why: "最后一条人工回复是你"}
    elif $l.state == "CHANGES_REQUESTED" then {on: "你", why: "\($l.who) 要求修改，你还没回复"}
    else {on: "你", why: "最后一条人工回复来自 \($l.who)"} end;

def ci: (.commits.nodes[0].commit.statusCheckRollup.state // null);

.me as $me
| .items
| map(select(.repository.owner.login != $me))
| map({
    kind: (if .__typename == "PullRequest" then "PR" else "issue" end),
    repo: .repository.nameWithOwner,
    number,
    title,
    url,
    draft: (.isDraft // false),
    ci: ci,
    updated: .updatedAt[0:10],
    waiting: waiting($me)
  })
| sort_by(.waiting.on != "你", .updated)
