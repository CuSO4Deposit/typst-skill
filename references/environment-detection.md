# Environment Detection

Use this reference before compiling or previewing.

## Priority

1. Try direct `typst` from the current environment.
2. If direct Typst is unavailable, search upward for `flake.nix`.
3. If a flake exists, check whether `nix develop -c typst --version` works.
4. If both paths fail, continue in source-only mode and say that compile/preview is unavailable.

## Search Scope

Check the most relevant working context:

- the Typst project directory being edited
- the current working directory
- a user-chosen output directory when the work is being created from scratch

## Failure Handling

- Keep the original Typst error when compile runs and fails.
- Do not claim nix support exists unless `nix develop -c typst --version` succeeds.
- Font failures are common. Diagnose them clearly, but do not pretend the skill can install fonts on every machine.
