# Shell

Lineage: POSIX sh, ShellCheck, the Unix tradition of small filters.
Scope: scripts. Interactive config (zsh, `~/.zshrc`) is out of scope.

## Tooling owns the mechanics

`shellcheck` owns correctness lint; `shfmt` owns formatting. Both run
clean before a script is done. Repo config wins.

## Role and size limit

Shell glues programs together: pipelines, installers, build and flash
wrappers, one-off automation. It is the right tool when the job is
mostly calling other programs.

Move to [Python](python.md) when the script needs arrays or maps,
structured data (JSON, YAML), non-trivial string handling, or passes
roughly 100 lines. This is the Unix rules of Parsimony and Economy.

## Dialect

- Default `#!/bin/sh` and POSIX only. Portable across Linux, macOS,
  BusyBox and WSL.
- Use bash only for a stated reason, with `#!/usr/bin/env bash`, and
  write the reason in a comment at the top.
- zsh is for interactive use, not for scripts others will run. On the
  user's machines the interactive shell is zsh: startup config goes in
  `~/.zshrc`, not `~/.bashrc`.

## Safety

- Start with `set -eu`. Know that `set -e` has gaps (conditions,
  pipelines, `&&` lists); do not rely on it alone for error handling.
- `set -o pipefail` was added to POSIX only in POSIX.1-2024 (it came
  from ksh93). Older shells reject it, and some old `/bin/sh` still
  do. In portable scripts guard it:
  `(set -o pipefail 2>/dev/null) && set -o pipefail`.
- Quote every expansion: `"$var"`, `"$@"`. Unquoted is a bug unless
  word splitting is deliberate and commented.
- Tests: `[ ]`, not `[[ ]]`. Be explicit: `[ -n "$x" ]`,
  `[ -z "$x" ]`.
- `printf`, not `echo`, for anything with variables or escapes.
- `command -v tool`, not `which`.
- `--` before positional arguments that could start with `-`.
- `cd dir || exit 1`. Never continue in the wrong directory.
- Guard destructive paths: `rm -rf "${dir:?}/sub"`. Never
  `rm -rf "$var/"` with an unchecked `$var`.
- Temporary files: `mktemp`, with `trap 'rm -f "$tmp"' EXIT`.
- No `eval`. No parsing `ls`. Loop over globs or use `find -exec` or
  `find ... -print0 | xargs -0`.
- Do not hide failures with `|| true` unless commented.

## Interface (Unix rules applied)

For scripts that agents call, read [cli-design.md](../cli-design.md)
first: it overrides some of these rules.

- Results on stdout, diagnostics on stderr, meaningful exit codes.
- Silent on success. Opt-in `-v`.
- Accept arguments or stdin. No prompts unless attached to a terminal
  and the user asked.
- Print usage on `-h` and on bad arguments (to stderr, exit non-zero).
- Check required tools and variables at the top; fail early with a
  clear message.
- Idempotent: running twice leaves the same state. Say "unchanged"
  when nothing changed.
- Destructive or system-wide actions get `--dry-run` or a clear
  preview.
- Policy (paths, names, counts) comes from arguments or environment
  with defaults, not buried constants.

## Verify

`sh -n script` for syntax, `shellcheck` for lint, then run it: with an
empty and an already-installed state, with a path containing spaces, and
in a throwaway `$HOME` or temp dir when it writes files.
