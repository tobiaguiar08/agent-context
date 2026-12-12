# Commit structure

Modeled on the Zephyr contribution guidelines.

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
- Body: prose explaining why, wrapped at 72 columns. Not a list.
- No planning or tooling metadata in the message.

Message details live in the generate-commit-message skill.

## Planning

Before coding, sketch the commit series: one line per commit, in
order, each with how it is verified. If a step cannot be verified
alone, merge it with its neighbor or split differently.
