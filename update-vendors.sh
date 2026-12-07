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
    # Keep only readable guidance (Markdown) and licenses, not upstream code or test data.
    find "$tmp/repo" -type f -not -iname '*.md' -not -iname 'LICENSE*' -not -iname 'NOTICE*' -delete
    # Drop upstream agent instruction files so they cannot steer projects that use these checklists.
    find "$tmp/repo" -type f \( -name CLAUDE.md -o -name AGENTS.md -o -name GEMINI.md \) -delete
    find "$tmp/repo" -type d -empty -delete
    mv "$tmp/repo" "vendor/$name"
  else
    echo "  Could not fetch $repo, keeping any existing copy." >&2
  fi
  rm -rf "$tmp"
done
echo "Vendors updated. Review the diff before committing."
