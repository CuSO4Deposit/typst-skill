# Touying Slides

Read this reference only when the user explicitly asks for slides, a deck, a presentation, or Touying.

Touying is an extension path for Typst, not the default document workflow. For slides, prefer configurations that are stable, controllable, and appropriate for content-heavy material. Only add more decorative themes or navigation elements when the user explicitly wants that direction.

## Theme And Navigation

- Start from `themes.simple` by default unless the user asks for a different visual direction.
- Do not default to `themes.dewdrop`. In this environment it has produced `layout did not converge within 5 attempts` warnings, and its `mini-slides` navigation expands too aggressively in longer decks.
- Disable automatic elements that pollute the top of the page by default, especially `subslide-preamble`.
- `subslide-preamble` can surface in-page `==` subheadings as page-top labels. That is usually theme behavior, not a real content-order bug, so do not "fix" it by rearranging content first.
- Treat `header` and `header-right` as optional light navigation. Do not enable both by default.
- If navigation is needed, start with a minimal left-side `header` only, then adjust top spacing with `config-page(margin: ...)` so the header does not crowd the top edge.

## Cover And Metadata

- Treat `config-info` as metadata configuration, not as the primary visual title for the cover slide.
- Put the actual visible cover title directly in `#title-slide[...]` and set the larger cover typography there.
- Author, date, and other structured metadata can live in `config-info`, but it should not be the only source of cover-slide hierarchy.

## Content Framing

- When explaining engineering workflows, harnesses, orchestrators, or toolchains, prefer a "code / repository snippet" presentation style over abstract process-diagram prose.
- For systems such as OpenSpec, Superpowers, or gstack, a two-column comparison is usually a better fit:
  - the left column shows the "without harness" case using drifting code, direct commands, or ad hoc flow
  - the right column shows the "with harness" case using spec trees, `spawn(...)`, slash commands, or more structured repository-like snippets
- This framing is usually easier for technical audiences to read and more faithful to how the underlying systems are actually used.

## Links And Visible Text

- Be careful with long links on references slides.
- Avoid raw `@...` segments in visible link labels. Typst may misread them as labels or reference-like syntax.
- If the source text includes `@`, rewrite the visible label into a readable title and keep the full URL in the link target instead.

## Post-Compile Checks

- After generating a deck, do not assume that logical slides match physical PDF pages.
- Check for overflow, unexpected pagination, extra blank pages, or content that has been pushed out of the visible area.
- If tools such as `pdfinfo`, `pdftotext`, or `mutool` are available, use them for more precise pagination and page inspection.
- If those tools are unavailable, say that precise pagination diagnosis is unavailable instead of claiming the layout is fine.
