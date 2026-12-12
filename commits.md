# Commit structure

Modeled on the Zephyr contribution guidelines.

## Default: commit, leave the tree clean

Commit finished work by default. Do not end a task with a dirty working
tree unless the user asks to leave changes uncommitted.

- Commit each logical change as it is done, not in one batch at the end.
- Never push. Pushing, force-pushing and posting stay user actions.
- Never commit secrets (`.env`, credentials, keys). Stop and tell the
  user instead.
- Do not commit unrelated changes you did not make. Report them.
- Work in progress that cannot yet build or pass tests is not
  committed; fix it first, or report it as unfinished.
- On a branch the user is revising for review, follow the rewrite
  rules in the user's own instructions, not this default.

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

## Message

- Subject: `area: imperative summary`, at most 72 characters.
- Body: prose paragraphs explaining why, wrapped at 72 columns. Never
  bullet points or lists.
- Follow the Linux kernel commit message guidelines.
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
