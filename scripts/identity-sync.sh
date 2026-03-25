#!/usr/bin/env bash
# identity-sync.sh — Sync identity and memory files to a identity backup repository
#
# Usage:
#   identity-sync.sh                    Sync workspace files to identity backup repo
#   identity-sync.sh --dry-run          Show what would be synced without doing it
#
# Environment:
#   MEMORY_WORKSPACE    Root workspace directory (default: current directory)
#   IDENTITY_REPO       Git remote URL for the identity backup repository (required)
#   IDENTITY_BRANCH     Branch to push to (default: main)
#   GIT_AUTHOR_NAME     Git author name (default: agent)
#   GIT_AUTHOR_EMAIL    Git author email (default: agent@localhost)

set -euo pipefail

WORKSPACE="${MEMORY_WORKSPACE:-.}"
IDENTITY_REPO="${IDENTITY_REPO:-}"
IDENTITY_BRANCH="${IDENTITY_BRANCH:-main}"
GIT_AUTHOR_NAME="${GIT_AUTHOR_NAME:-agent}"
GIT_AUTHOR_EMAIL="${GIT_AUTHOR_EMAIL:-agent@localhost}"
DRY_RUN="${1:-}"
TEMP_DIR=""

cleanup() {
  if [ -n "$TEMP_DIR" ] && [ -d "$TEMP_DIR" ]; then
    rm -rf "$TEMP_DIR"
  fi
}
trap cleanup EXIT

# Files to sync (relative to workspace)
SYNC_FILES=(
  "MEMORY.md"
  "IDENTITY.md"
  "SOUL.md"
  "AGENTS.md"
  "HEARTBEAT.md"
  "TOOLS.md"
)

# Memory directory files to sync
SYNC_MEMORY_PATTERNS=(
  "memory/*.md"
  "memory/*.json"
)

if [ -z "$IDENTITY_REPO" ]; then
  echo "Error: IDENTITY_REPO environment variable is required."
  echo ""
  echo "Set it to your identity backup git remote URL:"
  echo "  export IDENTITY_REPO=https://github.com/org/identity backup-agent.git"
  echo ""
  echo "Or with a GitHub App token:"
  echo "  export IDENTITY_REPO=https://x-access-token:\$TOKEN@github.com/org/identity backup-agent.git"
  exit 1
fi

echo "═══════════════════════════════════════════════════════"
echo "  IDENTITY SYNC — $(date +%Y-%m-%d\ %H:%M)"
echo "═══════════════════════════════════════════════════════"
echo ""
echo "  Workspace: $WORKSPACE"
echo "  Identity backup:  $IDENTITY_REPO"
echo "  Branch:    $IDENTITY_BRANCH"
echo ""

# Collect files to sync
files_to_sync=()

for f in "${SYNC_FILES[@]}"; do
  if [ -f "$WORKSPACE/$f" ]; then
    files_to_sync+=("$f")
  fi
done

for pattern in "${SYNC_MEMORY_PATTERNS[@]}"; do
  for f in $WORKSPACE/$pattern; do
    [ -f "$f" ] || continue
    rel="${f#$WORKSPACE/}"
    files_to_sync+=("$rel")
  done
done

echo "  Files to sync: ${#files_to_sync[@]}"
for f in "${files_to_sync[@]}"; do
  size=$(ls -lh "$WORKSPACE/$f" | awk '{print $5}')
  echo "    $f ($size)"
done
echo ""

if [ "$DRY_RUN" = "--dry-run" ]; then
  echo "  (dry run — no changes made)"
  exit 0
fi

# Clone identity backup to temp directory
TEMP_DIR=$(mktemp -d)
echo "  Cloning identity backup..."
git clone --quiet --depth 1 --branch "$IDENTITY_BRANCH" "$IDENTITY_REPO" "$TEMP_DIR" 2>/dev/null || \
git clone --quiet "$IDENTITY_REPO" "$TEMP_DIR"

# Copy files
changed=0
for f in "${files_to_sync[@]}"; do
  mkdir -p "$TEMP_DIR/$(dirname "$f")"
  if ! cmp -s "$WORKSPACE/$f" "$TEMP_DIR/$f" 2>/dev/null; then
    cp "$WORKSPACE/$f" "$TEMP_DIR/$f"
    changed=$((changed + 1))
  fi
done

if [ "$changed" -eq 0 ]; then
  echo "  No changes detected. Identity backup is up to date."
  exit 0
fi

echo "  $changed file(s) changed."

# Commit and push
cd "$TEMP_DIR"
git config user.name "$GIT_AUTHOR_NAME"
git config user.email "$GIT_AUTHOR_EMAIL"
git add -A

# Generate commit message
summary=$(git diff --cached --stat | tail -1)
git commit --quiet -m "sync: $summary

Automated identity backup sync from workspace.
$(date -u +"%Y-%m-%dT%H:%M:%SZ")"

echo "  Pushing to $IDENTITY_BRANCH..."
git push --quiet origin "$IDENTITY_BRANCH"

echo ""
echo "  ✓ Identity backup synced successfully. $changed file(s) updated."
