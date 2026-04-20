# Output Conventions

Use this reference whenever the user has not already fixed a target directory.

- Offer `.artifacts/typst/` as the default directory.
- Ask the user to confirm the default before using it.
- If the user provides a directory, use that directory instead of the default.
- For new work, prefer `main.typ` and `main.pdf` unless the user asks for different names.
- For existing Typst projects, preserve the existing layout rather than moving files into the default artifact directory.
