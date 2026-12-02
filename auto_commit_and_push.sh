#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
cd -- "$script_dir"

repo_root=$(git rev-parse --show-toplevel)
cd -- "$repo_root"

git add --all

if ! git diff --cached --quiet; then
  timestamp=$(date '+%Y-%m-%d %H:%M:%S %z')
  git commit --quiet -m "Auto commit $timestamp"
fi

git push --quiet
