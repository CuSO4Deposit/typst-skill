#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCRIPT="$ROOT/scripts/detect_typst_env.sh"

if [[ ! -x "$SCRIPT" ]]; then
  echo "missing executable script: $SCRIPT"
  exit 1
fi

TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

output="$("$SCRIPT" "$TMPDIR")"
printf '%s\n' "$output" | grep -q '^mode='
printf '%s\n' "$output" | grep -q '^project_dir='
printf '%s\n' "$output" | grep -q '^typst_cmd='
