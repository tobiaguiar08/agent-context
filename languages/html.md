# HTML and CSS (system-design pages and visual output)

Scope: pages that present system designs, diagrams, reports and
learning material. Pairs with [graphics.md](graphics.md).

## Tooling owns the mechanics

Validate with the W3C validator or `html-validate`. Format with
`prettier` if the repo has it. Repo config wins.

## Principles

- **One self-contained file.** Inline CSS, inline SVG, data embedded in
  the file. No CDN, no network needed. It opens from `file://` and
  survives being emailed or archived.
- **Semantic first.** `header`, `main`, `nav`, `section`, `figure`,
  `figcaption`, `table`, `ul`. Not `div` for everything. Headings
  nest in order.
- **Progressive enhancement.** Content reads without JavaScript.
  JavaScript adds interaction on top.
- Minimal skeleton, always: `<!doctype html>`, `<html lang>`,
  `<meta charset>`, `<meta name="viewport">`, `<title>`.
- **Policy in CSS custom properties.** Colors, spacing, type scale and
  stroke width are variables in `:root`. Restyling changes one block,
  not every rule. (Unix: separate policy from mechanism.)
- **Data in one place.** Put node lists, tables and numbers in a
  `<script type="application/json">` block or a table, and render from
  it. (Unix: fold knowledge into data.)
- Layout with grid and flex. Relative units (`rem`, `%`, `ch`). No
  fixed pixel page widths. No `!important` unless overriding a third
  party.
- System font stack by default; add a web font only if it is embedded
  and justified.

## Accessibility and comfort (not optional)

- Text contrast at least WCAG AA: 4.5:1 body, 3:1 large text and
  graphical elements.
- Never encode meaning in color alone. Add shape, label or pattern.
- Support `prefers-color-scheme` (light and dark) and
  `prefers-reduced-motion`.
- Everything interactive is keyboard reachable with a visible focus
  state.
- Meaningful images and SVG get `<title>`/`aria-label` or `alt`;
  decorative ones are hidden from assistive tech.
- Print stylesheet for pages people will export to PDF.

## Design (for beautiful, readable pages)

- One page, one message. Lead with the conclusion, then the evidence.
- Hierarchy through size, weight and whitespace, not decoration.
- Small palette: 1 accent, 1 to 3 semantic colors, neutrals. Reuse
  each color for the same meaning everywhere.
- Consistent spacing scale (for example 4/8/16/24/32). Align to a grid.
- Line length 60 to 75 characters for prose.
- Tables for comparisons. Prose for reasoning. Diagrams for structure
  and flow.

## Verify

Open the file in a real browser or headless Chromium and look at a
screenshot at narrow and wide widths, in light and dark mode. Run the
validator. Tab through the page. Claiming a page looks right without
rendering it is unverified.
