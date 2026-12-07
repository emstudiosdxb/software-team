#!/usr/bin/env bash
# PreToolUse hook: block edits to secrets and production files.
set -euo pipefail

file=$(jq -r '.tool_input.file_path // empty')
[ -z "$file" ] && exit 0

base=$(basename "$file")
case "$base" in
  .env | .env.* | *.pem | *.keystore | *.p12)
    [ "$base" = ".env.example" ] && exit 0
    echo "BLOCKED: protected secret file: $file" >&2
    exit 2
    ;;
esac

case "/$file" in
  */prod/* | */production/* | *.prod.* | *.production.*)
    echo "BLOCKED: production file: $file" >&2
    exit 2
    ;;
esac
