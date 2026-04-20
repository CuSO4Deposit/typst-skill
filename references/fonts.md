# Fonts

Use this reference when a document includes CJK text, when the user asks about fonts, or when compile/preview is involved.

## Policy

- Prefer fonts already available in the current environment.
- In nix-based projects, prefer managed `fontPaths` or project-declared fonts.
- Avoid hard-coding machine-private absolute font paths into generated Typst source.
- Treat font issues as diagnosable and configurable, not as something this skill can auto-install globally.

## Common Font References

### Sans Serif

- `DejaVu Sans`
- `Liberation Sans`
- `Noto Sans`
- `Noto Sans CJK SC`
- `Source Han Sans SC`

### Serif

- `DejaVu Serif`
- `Liberation Serif`
- `Noto Serif`
- `Noto Serif CJK SC`
- `Source Han Serif SC`

### Monospace

- `DejaVu Sans Mono`
- `Liberation Mono`
- `Noto Sans Mono`

## Working Rules

- If the user does not specify fonts, choose common family names that are easy to substitute.
- If the document is CJK-heavy, prefer referencing a known CJK-capable family before compiling.
- In nix projects, prefer solving missing font coverage with project-level font paths instead of host-specific filesystem paths.

## Diagnosis

- If Typst reports missing glyphs or missing font family matches, explain that the failure is likely font-related.
- Say which class of font is probably missing, such as CJK sans-serif or serif coverage.
- Recommend one of these next steps:
  - switch to a commonly available font family
  - add font paths in the project's nix setup
  - install or expose the needed fonts in the local environment
