# Preferred tools

## Fetching web data

1. A plain text fetch tool (WebFetch in Claude): free, text only, works
   on public pages that do not block bots.
2. `agent-browser` CLI: free, local Rust CLI plus Chrome over CDP. Use
   it for dynamic pages or auth walls the plain fetch cannot handle.
   It returns the accessibility tree with element refs (`@e1`, `@e2`),
   about 82% fewer tokens than screenshot-based tools. Install:
   `npm i -g agent-browser && agent-browser install`. Use `snapshot`
   for AI-friendly DOM state, element refs for interaction.
3. Notice recurring fetch patterns and propose wrapping them as
   dedicated tools. When the same fetch and parse logic comes up more
   than once, suggest a named tool (for example a skill file that calls
   `agent-browser` with the snapshot and extraction steps baked in for
   that source) and list it under Dedicated tools in your tool's file.

## PDF files

Use `pdftotext`, not a generic file-read tool. Read the PDF directly
only when the user asks to analyze images or charts inside it.

## Dependencies that need sudo

Run the install in tmux, where the user can watch it and type the
password: either a split pane in the current window or a dedicated
session named `pair`.

- Open and split it as in "tmux panes" in [desktop.md](desktop.md).
- Ask before each privileged action, unless the user just asked for it.
- Never read, store or send the password. The user types it.
- If no client is attached to the session, the user cannot see the
  prompt. Ask the user to attach, or open a terminal on it under the
  focus rule in [desktop.md](desktop.md).
- Read the result from the pane and check the exit status.
- Close the pane or session when finished, as in "Release what you
  open" in [working-rules.md](working-rules.md).
- Without tmux, give the user the command to run.
