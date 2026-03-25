#!/usr/bin/env bash
# memory-decay.sh — Track memory file freshness via created/lastTouched/touchCount
#
# Usage:
#   memory-decay.sh scan          — inventory all memory files, init new entries
#   memory-decay.sh touch <file>  — mark a file as referenced (update lastTouched, increment touchCount)
#   memory-decay.sh report        — show hot/warm/cold/frozen classification
#   memory-decay.sh prune         — list frozen candidates for archival/compression
#   memory-decay.sh stats         — summary counts per temperature band
#
# Environment:
#   MEMORY_WORKSPACE  — root workspace directory (default: current directory)

set -euo pipefail

WORKSPACE="${MEMORY_WORKSPACE:-.}"
META_FILE="$WORKSPACE/memory/memory-meta.json"
MEMORY_DIR="$WORKSPACE/memory"

# Temperature thresholds (days since last touched)
HOT_DAYS="${MEMORY_HOT_DAYS:-3}"
WARM_DAYS="${MEMORY_WARM_DAYS:-14}"
COLD_DAYS="${MEMORY_COLD_DAYS:-30}"
# Beyond COLD_DAYS = frozen

now_epoch() { date +%s; }
now_iso() { date -u +"%Y-%m-%dT%H:%M:%SZ"; }
days_ago() { echo $(( ( $(now_epoch) - $1 ) / 86400 )); }

ensure_meta() {
  if [ ! -f "$META_FILE" ]; then
    mkdir -p "$(dirname "$META_FILE")"
    echo '{}' > "$META_FILE"
  fi
}

classify() {
  local days=$1
  if [ "$days" -le "$HOT_DAYS" ]; then
    echo "🔴 hot"
  elif [ "$days" -le "$WARM_DAYS" ]; then
    echo "🟠 warm"
  elif [ "$days" -le "$COLD_DAYS" ]; then
    echo "🔵 cold"
  else
    echo "🧊 frozen"
  fi
}

# Cross-platform stat for file modification time
file_mtime() {
  stat -f %m "$1" 2>/dev/null || stat -c %Y "$1" 2>/dev/null
}

# Cross-platform epoch to ISO
epoch_to_iso() {
  date -r "$1" -u +"%Y-%m-%dT%H:%M:%SZ" 2>/dev/null || \
  date -d "@$1" -u +"%Y-%m-%dT%H:%M:%SZ" 2>/dev/null
}

# Cross-platform ISO to epoch
iso_to_epoch() {
  date -jf "%Y-%m-%dT%H:%M:%SZ" "$1" +%s 2>/dev/null || \
  date -d "$1" +%s 2>/dev/null || \
  echo "$(now_epoch)"
}

cmd_scan() {
  ensure_meta
  local added=0

  for f in "$MEMORY_DIR"/*.md "$MEMORY_DIR"/*.json; do
    [ -f "$f" ] || continue
    local basename=$(basename "$f")
    [ "$basename" = "memory-meta.json" ] && continue

    local exists=$(jq -r --arg k "$basename" 'has($k)' "$META_FILE")
    if [ "$exists" = "false" ]; then
      local mtime=$(file_mtime "$f")
      local created=$(epoch_to_iso "$mtime")

      jq --arg k "$basename" \
         --arg c "$created" \
         --arg t "$created" \
         '. + {($k): {created: $c, lastTouched: $t, touchCount: 0}}' \
         "$META_FILE" > "$META_FILE.tmp" && mv "$META_FILE.tmp" "$META_FILE"
      added=$((added + 1))
    fi
  done

  echo "Scanned memory directory. Added $added new entries. Total: $(jq 'length' "$META_FILE") tracked files."
}

cmd_touch() {
  ensure_meta
  local file="$1"
  local basename=$(basename "$file")
  local now=$(now_iso)

  local exists=$(jq -r --arg k "$basename" 'has($k)' "$META_FILE")
  if [ "$exists" = "false" ]; then
    local mtime
    if [ -f "$MEMORY_DIR/$basename" ]; then
      mtime=$(file_mtime "$MEMORY_DIR/$basename")
    else
      mtime=$(now_epoch)
    fi
    local created=$(epoch_to_iso "$mtime")

    jq --arg k "$basename" \
       --arg c "$created" \
       --arg t "$now" \
       '. + {($k): {created: $c, lastTouched: $t, touchCount: 1}}' \
       "$META_FILE" > "$META_FILE.tmp" && mv "$META_FILE.tmp" "$META_FILE"
  else
    jq --arg k "$basename" \
       --arg t "$now" \
       '.[$k].lastTouched = $t | .[$k].touchCount += 1' \
       "$META_FILE" > "$META_FILE.tmp" && mv "$META_FILE.tmp" "$META_FILE"
  fi

  echo "Touched: $basename ($(jq -r --arg k "$basename" '.[$k].touchCount' "$META_FILE") total touches)"
}

cmd_report() {
  ensure_meta
  local now_ep=$(now_epoch)

  echo "═══════════════════════════════════════════════════════"
  echo "  MEMORY DECAY REPORT — $(date +%Y-%m-%d)"
  echo "═══════════════════════════════════════════════════════"
  echo ""

  jq -r 'to_entries | sort_by(.value.lastTouched) | reverse | .[] |
    "\(.key)\t\(.value.created)\t\(.value.lastTouched)\t\(.value.touchCount)"' "$META_FILE" | \
  while IFS=$'\t' read -r name created touched count; do
    local touch_ep=$(iso_to_epoch "$touched")
    local days=$(days_ago "$touch_ep")
    local temp=$(classify "$days")
    local size=""
    if [ -f "$MEMORY_DIR/$name" ]; then
      size=$(ls -lh "$MEMORY_DIR/$name" | awk '{print $5}')
    else
      size="gone"
    fi

    printf "  %s  %-45s %5s  %3dd ago  ×%s\n" "$temp" "$name" "$size" "$days" "$count"
  done

  echo ""
  echo "Legend: 🔴 hot (≤${HOT_DAYS}d) 🟠 warm (≤${WARM_DAYS}d) 🔵 cold (≤${COLD_DAYS}d) 🧊 frozen (>${COLD_DAYS}d)"
}

cmd_prune() {
  ensure_meta
  local now_ep=$(now_epoch)
  local found=0

  echo "Frozen memories (>${COLD_DAYS} days untouched, candidates for archival):"
  echo ""

  jq -r 'to_entries | .[] |
    "\(.key)\t\(.value.lastTouched)\t\(.value.touchCount)"' "$META_FILE" | \
  while IFS=$'\t' read -r name touched count; do
    local touch_ep=$(iso_to_epoch "$touched")
    local days=$(days_ago "$touch_ep")

    if [ "$days" -gt "$COLD_DAYS" ]; then
      local size=""
      if [ -f "$MEMORY_DIR/$name" ]; then
        size=$(ls -lh "$MEMORY_DIR/$name" | awk '{print $5}')
      fi
      printf "  🧊 %-45s %5s  %3dd ago  ×%s\n" "$name" "$size" "$days" "$count"
      found=1
    fi
  done

  [ "$found" = "0" ] && echo "  (none — all memories are warm or hot)"
}

cmd_stats() {
  ensure_meta
  local now_ep=$(now_epoch)
  local hot=0 warm=0 cold=0 frozen=0

  while IFS=$'\t' read -r touched; do
    local touch_ep=$(iso_to_epoch "$touched")
    local days=$(days_ago "$touch_ep")

    if [ "$days" -le "$HOT_DAYS" ]; then
      hot=$((hot + 1))
    elif [ "$days" -le "$WARM_DAYS" ]; then
      warm=$((warm + 1))
    elif [ "$days" -le "$COLD_DAYS" ]; then
      cold=$((cold + 1))
    else
      frozen=$((frozen + 1))
    fi
  done < <(jq -r '.[] | .lastTouched' "$META_FILE")

  echo "🔴 Hot:    $hot"
  echo "🟠 Warm:   $warm"
  echo "🔵 Cold:   $cold"
  echo "🧊 Frozen: $frozen"
  echo "   Total:  $((hot + warm + cold + frozen))"
}

case "${1:-help}" in
  scan)   cmd_scan ;;
  touch)  cmd_touch "${2:?Usage: memory-decay.sh touch <filename>}" ;;
  report) cmd_report ;;
  prune)  cmd_prune ;;
  stats)  cmd_stats ;;
  *)
    echo "Usage: memory-decay.sh {scan|touch <file>|report|prune|stats}"
    echo ""
    echo "Commands:"
    echo "  scan          Inventory all memory files, initialize new entries"
    echo "  touch <file>  Mark a file as referenced (updates lastTouched, increments touchCount)"
    echo "  report        Show hot/warm/cold/frozen classification for all files"
    echo "  prune         List frozen candidates for archival/compression"
    echo "  stats         Summary counts per temperature band"
    echo ""
    echo "Environment:"
    echo "  MEMORY_WORKSPACE    Root workspace directory (default: .)"
    echo "  MEMORY_HOT_DAYS     Hot threshold in days (default: 3)"
    echo "  MEMORY_WARM_DAYS    Warm threshold in days (default: 14)"
    echo "  MEMORY_COLD_DAYS    Cold threshold in days (default: 30)"
    exit 1
    ;;
esac
