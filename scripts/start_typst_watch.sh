#!/usr/bin/env bash
set -euo pipefail

source_file="${1:?missing source file}"
output_file="${2:?missing output file}"
project_dir="${3:-$(dirname "$source_file")}"

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mode=""
flake_dir=""
typst_cmd=""

while IFS='=' read -r key value; do
  case "$key" in
    mode) mode="$value" ;;
    flake_dir) flake_dir="$value" ;;
    typst_cmd) typst_cmd="$value" ;;
  esac
done < <("$ROOT/scripts/detect_typst_env.sh" "$project_dir")

case "$mode" in
  direct)
    exec "$typst_cmd" watch "$source_file" "$output_file"
    ;;
  nix)
    cd "$flake_dir"
    exec nix develop -c typst watch "$source_file" "$output_file"
    ;;
  *)
    echo "No runnable typst environment found for typst watch." >&2
    exit 1
    ;;
esac
