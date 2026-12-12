# Claude-specific notes

Only for Claude Code. Other agents ignore this file.

## Session naming

- The agent cannot run `/rename`. Once the session topic is clear, or
  when it shifts, end the reply with one line:
  `/rename <descriptive-kebab-name>`.
- Name the outcome or subject, not the first question. Suggest again
  only on a topic change.

## Task delegation

Spawn subagents to isolate context, parallelize independent work, or
offload bulk mechanical tasks. Do not spawn when the parent needs the
reasoning, when synthesis requires holding things together, or when
spawn overhead dominates.

Pick the cheapest model that can do the subtask well:
- Haiku: bulk mechanical work, no judgment.
- Sonnet: scoped research, code exploration, in-scope synthesis.
- Opus: subtasks needing real planning or trade-offs.

If a subagent realizes it needs a higher tier than itself, return to
the parent. The parent owns the final output and cross-spawn
synthesis. User instructions override.

## Dedicated tools

The orchestration logic lives in the linked files, not here.

- **youtube-connector**: transcript of a public YouTube video as plain
  text. See `~/.claude/skills/youtube-connector/SKILL.md`.
