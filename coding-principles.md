# Coding principles

Language-agnostic judgment for writing, editing, refactoring or
reviewing code. It holds only what a linter cannot check. Formatting,
naming mechanics, import order and line length live in the repo's tool
config (`.clang-format` and checkpatch, `pyproject.toml`, `tsconfig`
and eslint) and are authoritative there. Language idioms live in
[languages/](languages/): read the file for the code you touch.

## Precedence when rules conflict
1. The repo's existing conventions (match the surrounding file, then
   module, then project).
2. The language file in `languages/`.
3. This file.

Never reformat code you are not otherwise modifying.

## Core stance
- Optimise for the reader, not the writer. Code is clean when a
  teammate can change it safely.
- Simplest thing that works. Remove complexity rather than documenting
  it.
- Fix root causes, not symptoms. If you patch a symptom, say so and
  why.
- Boy-scout rule: leave touched code slightly better. No drive-by
  refactor of untouched code.
- DRY, but duplication is cheaper than the wrong abstraction. Wait for
  the third occurrence.
- No abstraction, configurability or generality for hypothetical
  future needs.
- Prefer the smallest change that solves the problem.

## Design and architecture
- Single responsibility: one reason to change per module, class or
  function.
- Depend on abstractions; inject dependencies rather than constructing
  them internally.
- Open/closed, Liskov, interface segregation, Law of Demeter:
  `a.b().c().d()` is a coupling smell.
- Prefer polymorphism or table dispatch over sprawling type switches.
- Isolate third-party code behind an adapter you own. Isolate
  concurrency from business logic.
- Hide internal structure: an object with behaviour and private data,
  or a plain data structure with public fields, not a hybrid.
- **State trade-offs for any non-obvious design choice:** what it
  costs, what it precludes, how it fails, what you rejected.
- Smells to flag: rigidity, fragility, immobility, needless complexity
  or repetition, opacity, long parameter lists, feature envy, shotgun
  surgery, primitive obsession, temporal coupling.

## Error handling
- Errors are part of the API. Define and document the failure
  contract.
- Fail fast and loudly on programmer errors; handle expected runtime
  failures gracefully.
- Never swallow an error silently. If you ignore one on purpose,
  comment why.
- Give context: what operation, on what input, expecting what.
- Validate at the boundary, trust internally. Clean up resources
  deterministically.

## Comments
- Express intent in code first. A comment admits the code did not say
  it.
- Good: rationale ("why this order matters"), warnings, non-obvious
  invariants, spec or datasheet references, legal headers, public API
  docs.
- Bad: restating the code, changelogs, closing-brace markers,
  attribution, commented-out code (delete it, git remembers), ownerless
  TODOs.

## No planning metadata in code (hard rule)
Planning artifacts are scaffolding, not part of the product. Never leak
them into code, comments, names or identifiers:
- No `phase1`, `step_3`, `part2`, `wip`, `v2_final` in file, directory,
  function or variable names.
- No comments describing the plan, the session, the roadmap, or "TODO
  in a later phase".
- No references to the tools, models or subagents used, or to the
  current machine or session.

A future reader with no memory of this conversation must understand the
code without it. The same ban applies to commit messages, see
[commits.md](commits.md).

## Critical zones
- Embedded: ISR handlers, synchronisation primitives, memory-mapped
  register access, linker scripts and their generators, startup code.
- Infra: trust boundary (auth checks, credential handling, secrets,
  TLS and certificate validation, ACL and firewall rules), auth path
  (login, session, token issuance and validation), failure handling for
  shared infra (network reconfiguration, DNS and routing changes,
  service failover; not local script error handling).

Who may write a zone and how it is verified: the rules in
[languages/c.md](languages/c.md), "Concurrency, ISRs and timing". Infra
zones follow the same rules: independent reviewer, stated assumptions,
tests that try to break it.

## Agent behaviour around code
- Do not invent APIs, register names or peripheral behaviour. Cite the
  header, datasheet or reference manual, or say you are unsure.
- When touching a critical zone, explain what it assumes about the
  hardware and what breaks if the assumption is wrong.
- Flag every environment assumption: toolchain, standard version, RTOS,
  memory map, endianness, alignment.
- If a change cannot be tested, say so and say what test is needed.
- If a requirement is ambiguous, ask instead of guessing.
