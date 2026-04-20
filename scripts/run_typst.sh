#!/usr/bin/env bash
set -euo pipefail

action="${1:?missing action}"
source_file="${2:?missing source file}"
output_file="${3:?missing output file}"
project_dir="${4:-$(dirname "$source_file")}"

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
    exec "$typst_cmd" "$action" "$source_file" "$output_file"
    ;;
  nix)
    cd "$flake_dir"
    exec nix develop -c typst "$action" "$source_file" "$output_file"
    ;;
  *)
    echo "No runnable typst environment found. Direct typst is unavailable and nix develop did not provide typst." >&2
    exit 1
    ;;
esac
