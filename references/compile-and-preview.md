# Compile And Preview

Use this reference when the user asks for PDF output or live preview.

- Default behavior is source-first. Do not compile unless the user asks for a PDF or verification requires it.
- Use `scripts/run_typst.sh` for compilation so environment detection stays centralized.
- Use `scripts/start_typst_watch.sh` for preview so `typst watch` and nix fallback behave the same way.
- After a successful compile, report both the `.typ` path and the output PDF path.
- After a failed compile, report the actual error and whether the command path was direct Typst or nix-backed Typst.
- When preview starts successfully, report the watched source path, the output PDF path, and that the watch process remains active.
- For slide decks, do not assume logical slides equal physical PDF pages. If pagination or overflow matters, inspect it explicitly.
- If exact inspection depends on external tools such as `pdfinfo`, `pdftotext`, or `mutool` and they are unavailable, say that precise page diagnosis is unavailable.
