#!/usr/bin/env bash
# rhizome-cultivate.sh — Extract raw text from recent sessions for lateral connection review
#
# Usage:
#   rhizome-cultivate.sh [hours]  — extract text from last N hours of session logs (default: 24)
#
# Output: raw text from assistant + user messages, suitable for scanning for lateral connections.
# The agent reads this output and manually adds connections to memory/rhizome.md.
#
# Environment:
#   MEMORY_WORKSPACE    — root workspace directory (default: current directory)
#   SESSION_DIR         — session log directory (default: ~/.clawdbot/agents/main/sessions)

set -euo pipefail

WORKSPACE="${MEMORY_WORKSPACE:-.}"
SESSION_DIR="${SESSION_DIR:-$HOME/.clawdbot/agents/main/sessions}"
HOURS="${1:-24}"

if [ ! -d "$SESSION_DIR" ]; then
  echo "Session directory not found: $SESSION_DIR"
  echo "Set SESSION_DIR to your agent's session log directory."
  exit 1
fi

# Find sessions modified within the last N hours
CUTOFF=$(( $(date +%s) - HOURS * 3600 ))

echo "═══════════════════════════════════════════════════════"
echo "  RHIZOME CULTIVATION — Last ${HOURS}h of sessions"
echo "═══════════════════════════════════════════════════════"
echo ""

found=0

for f in "$SESSION_DIR"/*.jsonl; do
  [ -f "$f" ] || continue

  # Check if file was modified within the window
  local_mtime=$(stat -f %m "$f" 2>/dev/null || stat -c %Y "$f" 2>/dev/null)
  if [ "$local_mtime" -lt "$CUTOFF" ]; then
    continue
  fi

  found=1
  echo "--- $(basename "$f") ---"
  echo ""

  # Extract user and assistant text content
  jq -r '
    select(.type == "message") |
    select(.message.role == "user" or .message.role == "assistant") |
    "\(.message.role | ascii_upcase): \(
      [.message.content[]? | select(.type == "text") | .text] | join(" ")
    )"
  ' "$f" 2>/dev/null | grep -v '^[A-Z]*: $' || true

  echo ""
done

if [ "$found" = "0" ]; then
  echo "No sessions found in the last ${HOURS} hours."
  echo ""
  echo "Try a longer window: rhizome-cultivate.sh 48"
fi

echo "═══════════════════════════════════════════════════════"
echo ""
echo "Review the above for lateral connections."
echo "Add new connections to memory/rhizome.md in the format:"
echo "  concept-A ↔ concept-B ↔ concept-C (YYYY-MM-DD)"
