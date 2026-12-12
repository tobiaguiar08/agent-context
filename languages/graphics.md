# Graphics and diagrams (front-end)

Scope: system-design diagrams, architecture and flow drawings, data
charts, sketches. Output lives in an HTML page per [html.md](html.md).

## Choose the cheapest tool that works

Go down the ladder only when the step above cannot do the job.

1. **Diagram as text** (Mermaid, Graphviz, D2): structure and flow when
   automatic layout is acceptable. Source is a short, diffable text
   file. Render to SVG.
2. **Hand-written or generated inline SVG**: when layout, annotation or
   look must be controlled. Default for designed system diagrams.
3. **D3** (or plain JS building SVG): data-driven charts and
   relationships that change with data.
4. **Canvas or WebGL**: only for thousands of elements, heavy
   animation or pixel work. Loses text, CSS and accessibility.
5. **Sketch look** (rough.js, Excalidraw): when the diagram is a draft
   and should read as unfinished.

Default is SVG: text-based, diffable, scalable, stylable with CSS,
searchable, accessible. A framework (React and similar) only when the
page has real shared state. No build step unless the code is large
enough to need one.

## Engineering rules

- **Diagram as data.** Describe nodes, edges and labels as JSON or a
  table. A small function renders it. Do not hand-place a hundred
  coordinates twice. (Unix: representation, generation.)
- **Pin and vendor** any library: fixed version, file copied into the
  repo or inlined. No CDN link that can change or vanish.
- JavaScript over about 200 lines: use TypeScript in strict mode. Avoid
  `any`; validate external data at runtime.
- Style through CSS classes and variables, not per-element attributes.
  One stylesheet change restyles every diagram.
- Rendering code is a mechanism; palette, sizes and labels are policy.
  Keep them apart.
- Keep SVG `viewBox` based so the drawing scales. No fixed pixel size.

## Visual rules for system-design drawings

- One diagram, one message. Split when it needs two.
- Boxes are components, arrows are flows. **Label every arrow** with
  what flows and over what protocol or medium.
- Show what matters for failure: **trust boundaries**, auth path,
  failure and retry paths, ownership of state, where data is stored.
- Layout by flow direction, top-to-bottom or left-to-right, never
  both. Group related parts in labelled containers.
- Align to a grid. Equal sizes for peers. Avoid crossing lines; reorder
  or reroute first.
- Consistent stroke width, corner radius and font size. Text at least
  12 px at the final display size.
- Small palette with fixed meaning (for example one color per layer or
  per trust zone). Color is never the only signal.
- Label on the element, not in a distant legend. Add a legend only
  for symbols that need it.
- Embedded layouts show timing and units where they matter: clocks,
  buses, priorities, latency, memory sizes.

## Charts

State the question the chart answers. Pick the form from the data
(comparison, trend, distribution, part-to-whole), not from decoration.
Start axes at zero for bars. Direct-label series. No 3D, no
decorative gradients.

## Verify

Render and look: narrow and wide, light and dark, zoomed to 200%.
Check text is not clipped, arrows land on their targets, nothing
overlaps, labels are readable. Export check: the SVG opens standalone
in a browser. If you cannot render, say the diagram is unverified.
