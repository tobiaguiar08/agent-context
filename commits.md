# Commit structure

Modeled on the Zephyr contribution guidelines.

## Default: commit, leave the tree clean

Commit finished work by default. Do not end a task with a dirty working
tree unless the user asks to leave changes uncommitted.

- Commit each logical change as it is done, not in one batch at the end.
- Push finished commits by default, under "Pushing" below.
- Never commit secrets (`.env`, credentials, keys). Stop and tell the
  user instead.
- Do not commit unrelated changes you did not make. Report them.
- Work in progress that cannot yet build or pass tests is not
  committed; fix it first, or report it as unfinished.
- On a branch the user is revising for review, follow the rewrite
  rules in the user's own instructions, not this default.

## Pushing

Push to the user's own repos by default, after every finished change,
unless the user said "never push" or "show me the push command". That
choice holds for the session, or always when written as `push: never`
or `push: show` in `.local/AGENTS.local.md`.

Before the push, verify:
- the remote URL is one of the user's repos and the branch is the one
  you worked on;
- the tree is clean and every commit you push passed the repo's
  checks;
- `git push --dry-run` names the expected remote, branch and ref
  range, and `git log <remote>/<branch>..HEAD` lists only your commits
  (all commits, for a new branch).

After the push, check that `git ls-remote <remote> <branch>` matches
`git rev-parse HEAD`. Report the remote, branch and pushed range.

Stay user actions: force-push, deleting remote branches or tags,
pushing to repos the user does not own (see
[upstream-prs.md](upstream-prs.md)), and posting anywhere. For those,
hand over the exact command.

## Rules

- One logical change per commit. If it can be described as two
  independent changes, it is two commits.
- Every commit builds and passes the relevant tests on its own. A
  reviewer or `git bisect` can land on any commit and find a working
  tree.
- Order commits so each depends only on earlier ones. Preparatory
  refactors and API additions come before their users.
- Keep refactoring, formatting and behavior changes in separate
  commits.
- A new test goes in the same commit as the code it covers, or in a
  commit after it. Never before code that makes it pass, unless the
  tree stays green.
- Fixes to an earlier commit in the same series are folded into that
  commit. No "fix typo", "oops" or "address review" commits in a
  final series.
- Don't mix unrelated cleanups into a feature commit. Flag them
  instead.
- Group by concern, not by the order the work happened in.

## Message

- Subject: `area: imperative summary`, at most 72 characters.
- Body: prose paragraphs explaining why, wrapped at 72 columns. Never
  bullet points or lists.
- Follow the Linux kernel commit message guidelines.
- Describe the problem first, then the change. Imperative mood in the
  body too ("Add X"), never "This commit adds".
- Self-contained: a reader of `git log` understands the change without
  the tracker, the chat or the review thread.
- The body says why, not how. Do not restate the diff by naming
  mechanisms (a flag, a struct, a build target) unless the reader cannot
  understand why without it.
- State a result only when it is re-runnable: the exact command, count
  or target. Never narrate that something was tested or verified, and
  never claim a result that did not happen.
- Reference another commit by at least 12 characters of its SHA and its
  subject: `commit e21d2170f366 ("subject")`. A bug fix adds a
  `Fixes: e21d2170f366 ("subject")` trailer when the culprit is known.
- No methodology commentary (no "TDD", "tests written first", "all
  failing then passing").
- No planning or tooling attribution, in the body or as a trailer.
  No `Co-Authored-By` for AI tools.
- Every commit carries `Signed-off-by` (`git commit -s`).

## Branch names

- `snake_case`, no prefix such as `feature/` or `fix/`.
- Short and descriptive of the change, e.g. `fix_build_warning`.

## Planning

Before coding, sketch the commit series: one line per commit, in
order, each with how it is verified. If a step cannot be verified
alone, merge it with its neighbor or split differently.
