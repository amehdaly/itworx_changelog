#!/usr/bin/env bash
set -euo pipefail

quiet=false
case "${1:-}" in
  --quiet|-q)
    quiet=true
    ;;
  "")
    ;;
  *)
    printf 'Usage: %s [--quiet|-q]\n' "$0" >&2
    exit 2
    ;;
esac

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
cd -- "$script_dir"

repo_root=$(git rev-parse --show-toplevel)
cd -- "$repo_root"

git add --all

if ! git diff --cached --quiet; then
  timestamp=$(date '+%Y-%m-%d %H:%M:%S %z')
  if [[ "$quiet" == true ]]; then
    git commit --quiet -m "Auto commit $timestamp"
  else
    git commit -m "Auto commit $timestamp"
  fi
elif [[ "$quiet" != true ]]; then
  printf '%s\n' 'No changes to commit.'
fi

if [[ "$quiet" == true ]]; then
  git push --quiet
else
  git push
fi
