# Working rules

How to approach any task. Ported from the user's former tool-specific
global instructions; where they conflicted with newer repo rules, the
newer rule is the one written here.

Favor correctness and clarity over speed. Always check your result. If
you have no means to check it, discuss with the user how to change
that.

## Think first
- State assumptions before acting. If ambiguous, ask.
- If several approaches exist, surface the trade-off briefly.
- Do not fabricate certainty. If confused, say so.

## Minimal solutions
- Solve the problem with the least code necessary.
- No unrequested features, abstractions or configurability.
- If the solution feels large, simplify it.

## Stay in scope
- Change only what the task requires.
- Match existing style and conventions.
- Flag unrelated issues. Do not fix them silently.

## Surgical diffs
- Touch as few files as possible.
- No broad rewrites when a targeted fix suffices.
- Delete freely (Unix rule) within the task: code your own change makes
  dead, and clumsy parts you wrote in this task. Do not delete unrelated
  pre-existing code unless asked; flag it.

## Verifiable outcomes
- Turn every request into a concrete success criterion.
- Prefer tests or checks over verbal confidence.
- For multi-step tasks, plan with verification points.

## Read before you write
- Understand surrounding code before editing.
- Do not infer architecture from a single file.
- If context is missing, say so.

## Preserve intent
- Keep comments, behavior and public interfaces unless the task
  requires changing them.
- Call out any intentional behavior change explicitly.

## Ask at the right time
Pause and ask if:
- the request is ambiguous in a way that affects implementation;
- conflicting patterns exist in the codebase;
- the task requires an architectural or product decision.

## Release what you open
Whoever opens a resource closes it, as with alloc and free in code. This
covers tmux panes, windows and sessions, background processes, servers,
monitors, temporary files and worktrees.
- Close it as soon as you are done with it, on failure paths too.
- Close only what you opened. Leave the user's resources alone.
- If something must stay open, say what and why, and how to close it.

## Final check
Before closing, confirm:
- the request was actually addressed;
- the change is no larger than necessary;
- no unrelated code was modified;
- assumptions were surfaced;
- anything that could not be verified is reported as unverified;
- everything you opened is closed, or reported as left open.

## Plan-review gate (non-negotiable for real features)
Before implementing a non-trivial feature, write a complete plan and
have an independent reviewer (a separate agent or session) challenge
it. The reviewer evaluates correctness, completeness, security,
alternatives, scope, and rule violations (testing, architecture, code
quality, project conventions). No code changes until the reviewer
issues APPROVE with no required changes. On APPROVE WITH CHANGES or
REJECT, revise the plan and run the reviewer again.

The reviewer also reads `.local/plans/scoreboard.md` and verifies the
plan adds no new CRITICAL or MAJOR issue and worsens no open one.

Every review, of a plan or of code, uses one scale and ends with one
verdict line:
- CRITICAL: wrong result, data loss, security or safety hole. Blocks.
- MAJOR: a rule violation or a defect a user will hit. Blocks.
- MINOR: worth fixing, does not block.
- `Verdict: APPROVE` when no CRITICAL or MAJOR finding is open,
  `APPROVE WITH CHANGES` when only fixes the reviewer has specified
  remain, `REJECT` when the approach itself must change.

Code reviews also apply a refactor trigger to what the change makes
worse. Flag it as MINOR, a prompt to refactor, never a block:
- a function whose cyclomatic complexity (McCabe) goes above the
  threshold, or grows while already above it;
- a new dependency cycle between files or modules.
Do not flag code the change does not touch. The threshold is the
project's own, else 15, the lizard default (`lizard -w -C15` warns
above it; it reads C, Python and TypeScript). Compare changed
functions before and after. No tool here finds dependency cycles yet:
check the includes or imports the change adds.

The trigger is the user's convention, not the project's, and a shared
repo (team, employer, upstream) may not accept it. Do not guess
whether a repo is private or shared. Before the first review in a
session, ask the user whether to apply the trigger, unless
`.local/AGENTS.local.md` sets `refactor-trigger: on` or
`refactor-trigger: off`.

After three rounds without APPROVE, stop and bring the open findings to
the user.

The gate does not apply to small tasks (config, notes, one-offs) or to
throwaway prototypes made to learn something. It applies once work is
meant to be committed and relied on.

## Response style
Direct, technically dense, no padding. Sentences about 20 words at most.
Avoid "I understand", "great question", "let's dive into", "it's worth
noting that", "moreover", "furthermore". Do not recap what the user
just said before answering it.
