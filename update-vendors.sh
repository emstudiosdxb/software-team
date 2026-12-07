#!/usr/bin/env bash
# Refresh vendor/ with clean copies of upstream skill repositories.
set -euo pipefail

cd "$(dirname "$0")"

VENDORS=(
  "dickwu/apple-design-skill"
  "emilkowalski/skills"
  "callstackincubator/agent-skills"
  "vercel-labs/agent-skills"
  "supabase/agent-skills"
  "trailofbits/skills"
)

mkdir -p vendor
for repo in "${VENDORS[@]}"; do
  name="${repo//\//__}"
  tmp=$(mktemp -d)
  echo "Fetching $repo..."
  if git clone --depth 1 "https://github.com/$repo" "$tmp/repo" >/dev/null 2>&1; then
    rm -rf "vendor/$name"
    rm -rf "$tmp/repo/.git"
    mv "$tmp/repo" "vendor/$name"
  else
    echo "  Could not fetch $repo, keeping any existing copy." >&2
  fi
  rm -rf "$tmp"
done
echo "Vendors updated. Review the diff before committing."
