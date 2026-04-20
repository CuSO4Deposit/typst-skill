#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCRIPT="$ROOT/scripts/run_typst.sh"

if [[ ! -x "$SCRIPT" ]]; then
  echo "missing executable script: $SCRIPT"
  exit 1
fi

TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

cat >"$TMPDIR/main.typ" <<'EOF'
#set page(width: 10cm, height: 10cm)
Hello
EOF

set +e
output="$("$SCRIPT" compile "$TMPDIR/main.typ" "$TMPDIR/main.pdf" "$TMPDIR" 2>&1)"
status=$?
set -e

if [[ $status -eq 0 ]]; then
  test -f "$TMPDIR/main.pdf"
else
  printf '%s\n' "$output" | grep -Eq 'typst|nix'
fi
