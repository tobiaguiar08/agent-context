# agent-context

Agent-agnostic instructions for AI coding agents. `AGENTS.md` is the
source of truth and stays small. It points to topic files for
principles, language rules, commit practice and project context. Agent
specific files (`CLAUDE.md` and similar) only point here.

## Layout

| Path | Content |
|---|---|
| `AGENTS.md` | Entry point: principles in brief, pointers to everything else |
| `unix-philosophy.md` | Unix rules and how to apply them |
| `measurement.md` | Vetting a measured number before trusting it |
| `shared-state.md` | Concurrent writers, idempotency, partial failure |
| `cli-design.md` | AXI principles for CLIs that agents build or use |
| `desktop.md` | Commands for windows, nvim and tmux panes, and the focus rule |
| `when-to-stop-designing.md` | Seven signals for ending design work |
| `coding-principles.md` | Language-agnostic code judgment, critical zones |
| `working-rules.md`, `testing.md` | How to approach tasks, test style, plan-review gate |
| `commits.md`, `upstream-prs.md` | Commit structure and messages, PRs on repos you do not own |
| `project-context.md` | Per-project instructions and `.local/` overrides |
| `languages/` | C, Python, shell, TypeScript, HTML, graphics |
| `profile.md`, `tools.md`, `tools/` | Profile, preferred tools, agent-specific notes |
| `install.sh` | Wires `AGENTS.md` into each agent's global config |

## Install

Requires a POSIX `sh`, `awk` and `mktemp`: Linux, macOS, WSL or Git
Bash. Clone anywhere, then run the script from the clone:

```sh
git clone https://github.com/tobiaguiar08/agent-context ~/agent-context
cd ~/agent-context
./install.sh
```

It adds one marked block to each agent's global instruction file, but
only if that agent's config directory already exists. The exception is
`~/.agents`, which is created when `~/.claude` or `~/.cline` exists.
Existing content in the file is kept.

| Agent | File | Block content |
|---|---|---|
| Shared (Cline) | `~/.agents/AGENTS.md` | request to read `@<clone>/AGENTS.md` |
| Claude Code | `~/.claude/CLAUDE.md` | `@~/.agents/AGENTS.md` import |
| Gemini CLI | `~/.gemini/GEMINI.md` | `@<clone>/AGENTS.md` import |
| Codex | `~/.codex/AGENTS.md` | instruction to read `<clone>/AGENTS.md` |
| OpenCode | `~/.config/opencode/AGENTS.md` | instruction to read `<clone>/AGENTS.md` |

Output per agent is `wired`, `ok` (already up to date), or `skip` (no
config directory). To enable an agent that was skipped, create its
config directory and run the script again.

The block holds the absolute path of your clone. If you move the clone,
run `./install.sh` again. The script is idempotent, so re-running is
always safe. Restart the agent after installing.

## Update

```sh
git pull
```

The Claude and Gemini imports read the live file, so changes apply at
the next session start. No reinstall is needed unless the clone moved.

## Uninstall

```sh
./install.sh --uninstall
```

It removes the marked block from each target. If the block was the only
content, the file is deleted too, which restores the state before the
first install. Everything else in those files is left alone. To remove
the repo as well, delete the clone.

## Machine-local additions

Put private or machine-specific instructions in the agent's own global
file, outside the marked block. The script never touches content
outside the block. Per-project instructions go in `AGENTS.md` at the
project root, or under `.local/`; see `project-context.md`.

## Verify

After installing, start a fresh agent session and ask it to list the
principles in `AGENTS.md`. If it cannot, the import was not loaded:
check the block in the agent's global file and that the path exists.
