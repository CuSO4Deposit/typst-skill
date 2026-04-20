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

grep -q 'references/slides-touying.md' "$ROOT/SKILL.md"
grep -q 'layout did not converge within 5 attempts' "$ROOT/references/slides-touying.md"
grep -q 'themes.simple' "$ROOT/references/slides-touying.md"
grep -q 'themes.dewdrop' "$ROOT/references/slides-touying.md"
grep -q 'subslide-preamble' "$ROOT/references/slides-touying.md"
grep -q 'config-info' "$ROOT/references/slides-touying.md"
grep -q '#title-slide' "$ROOT/references/slides-touying.md"
grep -q 'header-right' "$ROOT/references/slides-touying.md"
grep -q 'config-page(margin:' "$ROOT/references/slides-touying.md"
grep -q 'code / repository snippet' "$ROOT/references/slides-touying.md"
grep -q 'raw `@...` segments' "$ROOT/references/slides-touying.md"
grep -q 'pdfinfo' "$ROOT/references/slides-touying.md"
grep -q 'pdftotext' "$ROOT/references/slides-touying.md"
grep -q 'mutool' "$ROOT/references/slides-touying.md"
! grep -q '/home/' "$ROOT/references/slides-touying.md"
! grep -Eq '(^|[^[:alnum:]])~/' "$ROOT/references/slides-touying.md"
