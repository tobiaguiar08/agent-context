# CLI design for agents

Source: the AXI principles, <https://axi.md> (MIT, `kunchenguid/axi`),
restated here. Full specification:
<https://github.com/kunchenguid/axi/blob/main/.agents/skills/axi/SKILL.md>

Read this when you (a) build or wrap a CLI, script or tool that an agent
will call, or (b) choose and use a CLI. Every call costs tokens, and
every unclear answer costs another call.

## Building one

1. **Token-efficient output.** Print structured data as
   [TOON](https://toonformat.dev/), which is shorter than JSON. Convert
   at the output boundary; keep JSON or native data inside.
2. **Minimal default schemas.** Three or four fields per list item, such
   as id, title and status. Offer `--fields` for more. Set the default
   limit high enough that the common case needs one call.
3. **Truncate large text.** Show a preview, never drop the field. State
   the total size and offer `--full`, only when something was cut.
4. **Pre-computed aggregates.** Give the total, not only the page size
   (`30 of 847`). Add cheap summaries the caller would ask for next
   (`checks: 3/3 passed`).
5. **Definitive empty states.** Say `0 closed tasks`, with context.
   Blank output makes the caller retry to check that it worked.
6. **Structured errors and exit codes.**
   - Exit 0 for success and no-ops, 1 for error, 2 for usage.
   - Repeating a mutation is a no-op that says so, not an error.
   - No prompts. Every operation works from flags alone.
   - Reject unknown flags and arguments, and list the valid ones. An
     ignored filter returns wrong data that looks right.
   - Say what failed and which command fixes it. Do not leak raw stack
     traces or errors from dependencies.
   - Data and errors go to stdout, progress and debug logs to stderr.
7. **Ambient context.** A session hook may show compact state for the
   current directory at session start. Install it only from an explicit
   setup command. It is loaded every session, so keep it tiny. An
   on-demand skill file is the cheaper second path.
8. **Content first.** No arguments shows live data, not a usage text.
9. **Contextual next steps.** After output that leaves the next step
   open, suggest a few complete commands. Carry the current flags over
   and use placeholders such as `<id>`. Skip them when the answer is
   complete.
10. **Consistent help.** Every subcommand takes `--help`: flags,
    defaults, required arguments, two or three examples. The no-argument
    view names the tool and its path. `--version` (also `-v`, `-V`)
    prints the bare version without loading the rest of the program.

## Using a CLI that is not an AXI

Get the same effect from the caller's side:

- Ask only for the fields and rows you need: `--json` with a field list,
  `--limit`, a filter.
- Pass the non-interactive flags, so nothing waits for input.
- Check the exit status. Empty output means "none" only after a
  successful exit.
- Bound large output (`head`, `tail`, a file you search) and note the
  total, so a cut list is not read as complete.

For a recurring job, an existing AXI (for example `gh-axi` or
`chrome-devtools-axi`) is a candidate worth proposing. Get the user's OK
before installing or running a third-party package (`npx -y ...`): it
runs someone else's code.

## Where this conflicts with the Unix rules

[languages/shell.md](languages/shell.md) differs in three places:

| Topic | Agent-facing tool (AXI) | Filter or raw-data wrapper (Unix) |
|---|---|---|
| Errors | stdout | stderr |
| Success with nothing to show | definitive message | silence |
| No arguments | live content | usage, or read stdin |

A tool whose reader is an agent follows the AXI column. A filter, or a
wrapper whose stdout is another program's raw data, keeps the Unix
column. It still owes the rest: reject unknown input, give actionable
errors, use these exit codes, never prompt, stay idempotent.

In an agent-facing tool `-v` is the version, so call verbose output
`--verbose`.

Apply this to new tools, or when changing one anyway. Do not rewrite
existing tools for it.
