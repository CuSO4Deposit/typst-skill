# AGENTS

This repository publishes a single skill named `typst`.

## Scope

When working in this repository, treat the repository root as the skill root. Do not introduce a second nested skill directory such as `typst/SKILL.md`.

The public deliverable is the skill itself:

- `SKILL.md`
- `agents/openai.yaml`
- `references/*.md`
- `scripts/*.sh`

Tests in `tests/` validate the published layout and a small amount of shell behavior.

## Working Rules

- Keep published guidance portable. Do not add local filesystem references such as home-directory project paths.
- Keep `SKILL.md` concise and procedural. Put detailed domain guidance in `references/`.
- Preserve the skill boundary: general Typst authoring is the default workflow, and Touying slides are an extension path.
- Do not make machine-specific font installation promises. Font issues may be diagnosed, but environment-specific installation choices belong to the user or project.
- Keep helper scripts thin. They should centralize environment detection and command dispatch, not grow into a full CLI.
- When changing slide guidance, prefer reusable guidance over one-off notes copied from an individual deck review.

## Documentation Expectations

- `README.md` is user-facing. Keep it focused on what the skill is, how to install it, and how to validate it.
- `AGENTS.md` is contributor-facing. Keep it focused on repository conventions and publishing constraints.
- Avoid duplicating full reference content in `README.md`. Link conceptually and keep it shorter than the skill references.

## Validation Expectations

Before claiming the repository is in a good state, run:

```bash
bash tests/test_detect_typst_env.sh
bash tests/test_run_typst.sh
bash tests/test_skill_structure.sh
```

If wording changes break structure tests, update the tests so they still assert the intended rule rather than pinning to accidental phrasing.

## Editing Guidance

- Use ASCII by default.
- Prefer small edits that preserve the publishable shape of the skill.
- Do not add unrelated project boilerplate.
- Do not assume unpublished local references are acceptable just because they are convenient during development.
