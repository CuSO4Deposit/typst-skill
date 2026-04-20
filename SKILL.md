---
name: typst
description: Use when asked to write, edit, compile, or preview Typst documents or Typst-based slides, especially when PDF output, fonts, or typst watch may be involved.
---

# Typst

Use this skill for Typst authoring, edits, PDF generation, and preview flows.

## Workflow

1. Classify the request as authoring, editing, compiling, previewing, or slides.
2. If the user did not specify a target directory, read `references/output-conventions.md` and ask whether to use `.artifacts/typst/`.
3. Read `references/authoring.md` for general Typst writing.
4. Read `references/slides-touying.md` only for slide-oriented requests.
5. Read `references/fonts.md` when the document contains CJK, a font request, or any compile/preview step.
6. Before compiling or previewing, read `references/environment-detection.md` and `references/compile-and-preview.md`.
7. Use `scripts/run_typst.sh` for compile requests.
8. Use `scripts/start_typst_watch.sh` for preview requests.
9. For slide-oriented work, after deck generation, check for likely page overflow or pagination issues. If precise page-inspection tools are unavailable, state that limitation explicitly.

## Rules

- Default to generating or editing `.typ` source first.
- Compile only on user request or when verification is required.
- Preserve an existing Typst project layout when editing existing work.
- Do not claim PDF generation or preview succeeded unless the command actually ran successfully.
- Treat missing fonts as diagnosable environment issues. Prefer existing fonts or nix-managed font paths over machine-private fixes.
- For Touying slides, prefer stable, content-oriented defaults over decorative theme features that are known to misbehave in longer decks.
