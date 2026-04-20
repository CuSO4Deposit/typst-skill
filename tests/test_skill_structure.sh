#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

for path in \
  "$ROOT/SKILL.md" \
  "$ROOT/agents/openai.yaml" \
  "$ROOT/references/authoring.md" \
  "$ROOT/references/compile-and-preview.md" \
  "$ROOT/references/environment-detection.md" \
  "$ROOT/references/fonts.md" \
  "$ROOT/references/slides-touying.md" \
  "$ROOT/references/output-conventions.md" \
  "$ROOT/scripts/detect_typst_env.sh" \
  "$ROOT/scripts/run_typst.sh" \
  "$ROOT/scripts/start_typst_watch.sh"
do
  test -e "$path"
done
