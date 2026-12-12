# Unix philosophy

Source: Eric S. Raymond, "Basics of the Unix Philosophy", *The Art of
Unix Programming*, ch. 1.6
https://cscie2x.dce.harvard.edu/hw/ch01s06.html
(quotes McIlroy, Pike, Thompson, Spencer, Arnold, Knuth, Beck, Lesk).

Not a formal method. Bottom-up, pragmatic, grounded in experience.
Use it as judgment, not as a checklist.

Each rule: the rule, what it means, how to apply it. Rules that
conflict: prefer Simplicity, then Clarity.

## Origin: McIlroy's four

1. One program, one job. For a new job, build afresh instead of adding
   features to an old program.
2. Output of one program becomes input of another, unknown one. No
   extraneous output, no rigid columnar or binary input, no
   mandatory interactivity.
3. Build to be tried early, within weeks. Throw away clumsy parts.
4. Use tools over manual effort, even if you must build and discard
   them.

Summary: do one thing well, work together, use text streams as the
universal interface.

## Pike and Thompson

- You cannot guess where time goes. Measure before tuning, and tune
  only the part that dominates.
- Fancy algorithms are slow for small n, and n is usually small. They
  are also buggier. Use simple algorithms and simple data structures.
- Data dominates. Right data structures make the algorithm obvious.
- Thompson: when in doubt, use brute force.

## The rules

### Modularity: simple parts, clean interfaces

Complexity is the enemy. Keep global complexity low so most bugs are
local and a part can change without breaking the whole.

Apply:
- A module has one purpose, stated in one sentence without "and".
- It exposes a narrow interface and hides its internals. Callers
  never reach into another module's state.
- A fix touches one module. If it touches five, the boundaries are
  wrong.
- Do not extend a unit with an unrelated flag or mode; add a new unit.

### Clarity: clarity beats cleverness

Write for the next maintainer, which may be you in a year. Trading
large complexity for a small speed gain is a bad trade.

Apply:
- Choose the version a reader understands on first pass.
- If you had to decipher something twice, comment it so the third
  time is easy. Comment the why, not the what.
- No tricks unless measured need justifies them, and then isolate and
  document them.

### Composition: design to connect with other programs

Prefer simple, line-oriented text streams. A program should care as
little as possible about what is on the other end, so either end can
be replaced.

Apply:
- Tools read stdin or arguments, write results to stdout and
  diagnostics to stderr, and use exit codes.
- Prefer a plain text format that general tools (grep, awk, jq) can
  handle over a custom binary one. Accept a little parsing cost.
- Interactive parts go in one piece, the workhorse in another, joined
  by a simple command stream.
- If a stream interface is unnatural, expose the logic as a library
  with a well-defined API.

### Separation: policy apart from mechanism, interface apart from engine

Policy changes fast, mechanism slowly. Welding them together makes
policy rigid and destabilises mechanism when policy changes.

Apply:
- Thresholds, paths, names, retry counts and formatting are inputs
  (arguments, config), not constants in the logic.
- Test the mechanism thoroughly. Policy ages quickly and rarely
  earns the same test investment.
- UI or CLI front end holds policy; the engine behind it holds
  mechanism.

### Simplicity: add complexity only where you must

Resist technical machismo and checklist features. Small is beautiful.

Apply:
- Solve the stated problem. No speculative options, abstractions or
  configurability.
- If the solution feels big, find the smaller one before writing it.
- Delete code freely. Thompson: one of the most productive days was
  throwing away 1000 lines.

### Parsimony: write a big program only when nothing else will do

Size and internal complexity both count. Large programs invite
overinvestment in failed approaches because nobody wants to discard
visible work.

Apply:
- Before building, show by demonstration (a prototype, a spike) that
  the small approach fails.
- Prefer composing existing tools to writing a new large one.

### Transparency: design for visibility

Debugging is most of development time. A system is transparent when
you can see what it does and how, and discoverable when it exposes
internal state.

Apply:
- Build debug and inspection hooks in from the start, not as
  afterthoughts.
- Keep input and output formats simple enough that correct output is
  easy to check by eye or by script.
- Make state dumpable. A harness or test must be able to observe it.

### Robustness: child of transparency and simplicity

Robust means correct under unexpected conditions, not only normal
ones. Programs fail when they are too complex to reason about.

Apply:
- Avoid special cases; bugs live in them and in their interactions.
- Accept empty lists, empty strings and zero as valid input, since
  machine-generated input produces them.
- Handle unusually large input. Generated input stress-tests code.

### Representation: fold knowledge into data

Data is easier to verify than logic. Compare a conversion table with
the equivalent switch statement.

Apply:
- Where you can choose between complexity in code and in data,
  choose data: tables, lookup structures, config.
- While evolving a design, look for logic that can become a table.
- Show the structures and the flow becomes obvious.

### Least Surprise: do the least surprising thing

Connect to what users already know. Follow existing conventions for
flags, config formats and naming. `+` always means addition.

Apply:
- Copy the interface of analogous tools your audience already uses.
- Know the audience: end user, programmer and sysadmin expect
  different things.
- Don't make things almost the same as something familiar; make them
  clearly different or exactly the same.

### Silence: say nothing when nothing is surprising

Terse output keeps the important parts easy to find, for people and
for the next program in the pipe.

Apply:
- Success prints nothing, or only the requested result.
- No progress chatter, banners or color in output that may be piped.
  Verbosity is opt-in (`-v`).
- Treat the reader's attention as scarce.

### Repair: repair what you can, otherwise fail noisily and early

Worst bug: a failed repair that silently corrupts data discovered
much later.

Apply:
- Fail at the point of the error with a message saying what, where
  and why. Non-zero exit.
- Never swallow an error to keep going. Never return a plausible
  wrong value.
- Postel: be liberal in what you accept, conservative in what you
  send. Either fail noisily or pass strictly clean data on. Make the
  *spec* generous, not each implementation's interpretation.

### Economy: programmer time over machine time

Machine cycles are cheap. Spend them to save human effort.

Apply:
- Use the higher-level language or the existing library when speed is
  not the constraint.
- Exception for bare-metal and ISR code, where cycles, stack and
  latency are real constraints. Measure there too.

### Generation: write programs that write programs

Hand-hacking repetitive detail breeds errors. Generated code is
cheaper and more reliable when the generator's spec is simpler than
its output and the output needs no hand edits.

Apply:
- Generate tables, register definitions, boilerplate and bindings
  from one source of truth.
- Never hand-edit generated output. Change the spec or generator.
- Use this only when the spec really is simpler than the output.

### Optimization: prototype before polishing

Make it run, make it right, make it fast, in that order. Premature
optimization is the root of evil, and it blocks bigger wins elsewhere.

Apply:
- Get an unoptimised end-to-end slice working first. Use it to learn
  what to build and what not to build.
- Optimise only after measuring, and only the part that dominates.
- The strongest optimisation is not writing the code at all.

### Diversity: distrust "one true way"

No tool or design fits every use, including your own.

Apply:
- Prefer open, replaceable parts and hooks over closed, all-in-one
  designs.
- State the trade-off and the rejected alternative when picking a
  tool or approach.

### Extensibility: the future arrives sooner than you think

Not a license to add features you don't need yet. It is advice to
make adding them later easy.

Apply:
- Give every file format and protocol a version number, or compose it
  from self-describing parts that can be added or dropped.
- Keep joints flexible. Leave "If you ever need to..." comments
  where extension would plug in.
- Never assume the first design is final.
