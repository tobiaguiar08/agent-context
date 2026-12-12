# Unix philosophy

Source: Doug McIlroy, via https://principles.design/examples/unix-philosophy

## 1. Do one thing and do it well

Make each program do one thing well. To do a new job, build afresh
rather than complicate old programs by adding new "features."

Apply: one function, module, script or commit has one purpose. If the
description needs "and", split it. Don't extend an existing unit with
an unrelated flag or mode; add a new unit.

## 2. Write programs to work together

Expect the output of every program to become the input to another, as
yet unknown, program. Don't clutter output with extraneous
information. Avoid stringently columnar or binary input formats. Don't
insist on interactive input.

Apply: scripts and CLIs read stdin or arguments, write results to
stdout, diagnostics to stderr, and return meaningful exit codes. No
banners, colors or prompts in output meant for piping. Prefer
line-oriented text unless there is a stated reason not to.

## 3. Build a prototype as soon as possible

Design and build software to be tried early, ideally within weeks.
Don't hesitate to throw away the clumsy parts and rebuild them.

Apply: get a thin end-to-end slice running before polishing. Treat the
first version as disposable. Don't defend sunk cost.

## 4. Build software tools

Use tools in preference to unskilled help to lighten a programming
task, even if you have to detour to build the tools and expect to throw
some of them out afterwards.

Apply: when the same manual step recurs, wrap it in a script or
skill. Small throwaway tools are fine.
