#!/usr/bin/env bash
# PostToolUse hook: typecheck after TypeScript edits.
set -uo pipefail

file=$(jq -r '.tool_input.file_path // empty')
case "$file" in
  *.ts | *.tsx) ;;
  *) exit 0 ;;
esac

[ -f tsconfig.json ] || exit 0
[ -x node_modules/.bin/tsc ] || exit 0

output=$(node_modules/.bin/tsc --noEmit --pretty false 2>&1 | head -n 15)
if [ -n "$output" ]; then
  echo "$output" >&2
  exit 2
fi
