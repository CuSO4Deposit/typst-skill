#!/usr/bin/env bash
set -euo pipefail

input_dir="${1:-$(pwd)}"

canonicalize_dir() {
  local dir="$1"
  if [[ -d "$dir" ]]; then
    (cd "$dir" && pwd -P)
  else
    printf '%s\n' "$dir"
  fi
}

find_flake_dir() {
  local dir="$1"
  while [[ -n "$dir" && "$dir" != "/" ]]; do
    if [[ -f "$dir/flake.nix" ]]; then
      printf '%s\n' "$dir"
      return 0
    fi
    dir="$(dirname "$dir")"
  done
  if [[ "$dir" == "/" && -f "/flake.nix" ]]; then
    printf '/\n'
    return 0
  fi
  return 1
}

project_dir="$(canonicalize_dir "$input_dir")"
flake_dir=""

if command -v typst >/dev/null 2>&1; then
  printf 'mode=direct\n'
  printf 'project_dir=%s\n' "$project_dir"
  printf 'flake_dir=\n'
  printf 'typst_cmd=%s\n' "$(command -v typst)"
  exit 0
fi

if flake_dir="$(find_flake_dir "$project_dir" 2>/dev/null)"; then
  if command -v nix >/dev/null 2>&1 && (cd "$flake_dir" && nix develop -c typst --version >/dev/null 2>&1); then
    printf 'mode=nix\n'
    printf 'project_dir=%s\n' "$project_dir"
    printf 'flake_dir=%s\n' "$flake_dir"
    printf 'typst_cmd=nix develop -c typst\n'
    exit 0
  fi
fi

printf 'mode=unavailable\n'
printf 'project_dir=%s\n' "$project_dir"
printf 'flake_dir=%s\n' "$flake_dir"
printf 'typst_cmd=\n'
