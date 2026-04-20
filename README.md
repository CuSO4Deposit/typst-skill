# typst.skill

A skill for Typst authoring, PDF generation, and slide workflows.

This repository packages a single skill named `typst`. The skill helps an agent:

- write and edit Typst source
- compile Typst documents to PDF on demand
- start `typst watch` for preview flows
- fall back to `nix develop` when `typst` is not directly available
- handle Touying-based slides as an extension, without making slides the default workflow

## Repository Layout

```text
.
├── SKILL.md
├── agents/
│   └── openai.yaml
├── references/
│   ├── authoring.md
│   ├── compile-and-preview.md
│   ├── environment-detection.md
│   ├── fonts.md
│   ├── output-conventions.md
│   └── slides-touying.md
├── scripts/
│   ├── detect_typst_env.sh
│   ├── run_typst.sh
│   └── start_typst_watch.sh
└── tests/
    ├── test_detect_typst_env.sh
    ├── test_run_typst.sh
    └── test_skill_structure.sh
```

## What The Skill Does

The main workflow is defined in `SKILL.md`.

In practice, the skill is designed to:

- default to generating or editing `.typ` source before compiling
- ask the user before using the default output directory `.artifacts/typst/`
- preserve the layout of existing Typst projects when editing in place
- treat missing fonts as diagnosable environment issues
- prefer stable Touying defaults for longer slide decks
- avoid machine-specific references so the skill can be published and reused

## Installation

Install this repository as a single skill directory inside your Codex skills root.

For example, if your skills root is `<skills-root>/`, place this repository there as:

```text
<skills-root>/typst/
```

The required entrypoint is:

```text
<skills-root>/typst/SKILL.md
```

## Usage

This skill should trigger when the user asks an agent to:

- write a Typst document
- edit an existing `.typ` file
- compile Typst to PDF
- preview Typst output with `typst watch`
- build slides with Typst and Touying

Typical examples:

- "Use Typst to draft a short report."
- "Edit this Typst file and generate a PDF."
- "Make this into Touying slides."
- "Preview the deck with `typst watch`."

## Environment Model

The helper scripts implement a simple priority order:

1. Use direct `typst` if available.
2. Otherwise look for a relevant `flake.nix`.
3. If a flake exists, try `nix develop -c typst`.
4. If neither path works, continue in source-only mode and report that compile or preview is unavailable.

The skill does not assume that every machine has the same fonts, packages, or system tooling.

## Validation

Run the local checks with:

```bash
bash tests/test_detect_typst_env.sh
bash tests/test_run_typst.sh
bash tests/test_skill_structure.sh
```

Or in one command:

```bash
bash tests/test_detect_typst_env.sh && \
bash tests/test_run_typst.sh && \
bash tests/test_skill_structure.sh
```

## Publishing Constraints

This skill is intended for external publication.

That means repository changes should keep these constraints intact:

- no machine-specific local reference paths in published guidance
- no host-private font paths embedded in documentation
- no project-local assumptions that only work in one developer environment
- stable, portable references over ad hoc notes copied from one session

## Acknowledgements

This project was developed with reference to [akilrammohan/typst-skill](https://github.com/akilrammohan/typst-skill). That skill helped inform the overall structure and some of the Typst-oriented workflow design.

## License

This project is licensed under the MIT License. See [LICENSE](./LICENSE).
