# AGENTS.md

Agent-agnostic engineering context. Tool-specific files (CLAUDE.md etc.)
only point here.

## Principles

1. Do one thing well. New job: build afresh, don't bolt on features.
2. Write programs that work together. Plain, clean output; no
   interactive input required.
3. Prototype early. Throw away the clumsy parts and rebuild.
4. Build tools. Prefer a tool over manual toil, even if the tool is
   later discarded.

Detail and how to apply them: [unix-philosophy.md](unix-philosophy.md)

## Scope

Stop designing when the next change serves you, not the user, or the
problem is unproven. Seven stop signals: [when-to-stop-designing.md](when-to-stop-designing.md)

## Changes

Split work into small, independent, logical commits. Every commit
builds, passes tests, and leaves the tree bisectable.

Rules: [commits.md](commits.md)
