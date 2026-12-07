#!/usr/bin/env bash
# Install the software-team operating system into the current project.
# Usage (from the root of a project repo):
#   bash <(gh api repos/emstudiosdxb/software-team/contents/bootstrap.sh -H 'Accept: application/vnd.github.raw') --stack app
# Or from a local clone of software-team:
#   STUDIO_SRC=/path/to/software-team bash /path/to/software-team/bootstrap.sh --stack web
set -euo pipefail

REPO_OWNER="${STUDIO_REPO_OWNER:-emstudiosdxb}"
REPO_NAME="${STUDIO_REPO_NAME:-software-team}"
STACK="app"

while [ "$#" -gt 0 ]; do
  case "$1" in
    --stack)
      [ "$#" -ge 2 ] || { echo "--stack needs a value: app, web, or game."; exit 1; }
      STACK="$2"
      shift
      ;;
    *) echo "Unknown parameter: $1"; exit 1 ;;
  esac
  shift
done

case "$STACK" in
  app | web | game) ;;
  *) echo "Invalid --stack '$STACK'. Choose: app, web, or game."; exit 1 ;;
esac

TMP_DIR=""
cleanup() {
  if [ -n "$TMP_DIR" ]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup EXIT

if [ -n "${STUDIO_SRC:-}" ]; then
  SRC="$STUDIO_SRC"
else
  # git clone works for private repos using your existing GitHub credentials.
  TMP_DIR=$(mktemp -d)
  git clone --depth 1 "https://github.com/$REPO_OWNER/$REPO_NAME" "$TMP_DIR/src" >/dev/null
  SRC="$TMP_DIR/src"
fi

echo "Installing Software Team (stack: $STACK)..."
mkdir -p .claude/skills .claude/hooks .claude/vendor .github/workflows docs/pm docs/spec

# 1. Core skills, hooks, settings and CI
cp -R "$SRC/core/skills/." .claude/skills/
cp -R "$SRC/core/hooks/." .claude/hooks/
chmod +x .claude/hooks/*.sh
cp "$SRC/core/settings.json" .claude/settings.json
cp "$SRC/core/workflows/ci.yml" .github/workflows/ci.yml

# 2. PM files (never overwrite existing ones)
for doc in END-GOAL.md BACKLOG.md LOGBOOK.md; do
  if [ ! -f "docs/pm/$doc" ]; then
    cp "$SRC/core/templates/$doc" "docs/pm/$doc"
  fi
done

# 3. Stack-specific skills and workflows
cp -R "$SRC/stacks/$STACK/skills/." .claude/skills/
if [ -d "$SRC/stacks/$STACK/workflows" ]; then
  cp -R "$SRC/stacks/$STACK/workflows/." .github/workflows/
fi

# 4. Vendored upstream checklists
if [ -d "$SRC/vendor" ]; then
  cp -R "$SRC/vendor/." .claude/vendor/
fi

# 5. Assemble CLAUDE.md
cat "$SRC/core/CLAUDE.base.md" "$SRC/stacks/$STACK/CLAUDE.stack.md" > CLAUDE.md

echo "Installed. Review and commit .claude/, .github/, docs/ and CLAUDE.md."
