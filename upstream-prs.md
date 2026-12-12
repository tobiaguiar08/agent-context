# Contributing to upstream repos

For pull requests on repos the user does not own. Procedure: the
`upstream-pr-revision` skill.

- The agent never pushes or force-pushes. When the user asks for a
  push, hand over the exact command. Never post on an upstream repo
  without explicit instruction in that turn.
- Never work around a push denial: no other git invocations, wrappers
  or `gh`. If a harmless command is denied, retry it in a form that does
  not touch the denied action (for example `cd dir` instead of `-C`),
  never by rephrasing to dodge the rule.
- Never rewrite the PR branch in place. Work on `tmp/rewrite-<branch>`,
  keep `backup/<branch>-<short-old-head>`, and move the PR branch only
  after validation passes.
- A PR revision changes only what review asked for. Commit count and
  subjects stay the same unless the approved plan says otherwise.
- Do not rebase onto upstream just because it moved. Rebase only on
  conflicts or at the maintainer's request.
- Review replies are one line, with no process detail (no commit
  hashes, no "folded into").
- Working artifacts go under `.local/` at the repo root (the outermost
  repo for a submodule inside a workspace); see
  [project-context.md](project-context.md) for ignoring it.
