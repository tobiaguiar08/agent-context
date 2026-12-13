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

- Split the way Hyprland's dwindle layout does: along the pane's longer
  side in pixels. A pane counts as wide when its columns are more than
  twice its rows. A tall pane, the usual case because the chat often
  sits in a split already, gets the new pane below:
  `tmux split-window -v`. Vim calls this a horizontal split; tmux names
  it the other way round. Only a wide pane gets `-h`.
- Ask before each privileged action, unless the user just asked for it.
- Never read, store or send the password. The user types it.
- If no client is attached to the session, the user cannot see the
  prompt. Open a terminal on it or ask the user to attach.
- Read the result from the pane and check the exit status.
- Close the pane or session when finished, as in "Release what you
  open" in [working-rules.md](working-rules.md).
- Without tmux, give the user the command to run.
