#!/usr/bin/env python3
"""
session-index.py — Build and search an index of agent session transcripts.

Usage:
    python3 session-index.py build              Build/rebuild the session index
    python3 session-index.py search "query"     Search sessions for a phrase
    python3 session-index.py list [--recent N]  List sessions by date

The index enables post-compaction recall: when an agent loses context,
it can search session logs to recover what was discussed.

Environment:
    SESSION_DIR     Session log directory (default: ~/.clawdbot/agents/main/sessions)
    INDEX_FILE      Index output path (default: SESSION_DIR/session-index.json)
"""

import json
import os
import sys
import re
from pathlib import Path
from datetime import datetime

SESSION_DIR = os.environ.get("SESSION_DIR",
    os.path.expanduser("~/.clawdbot/agents/main/sessions"))
INDEX_FILE = os.environ.get("INDEX_FILE",
    os.path.join(SESSION_DIR, "session-index.json"))


def extract_text(session_path: Path) -> list[dict]:
    """Extract text messages from a JSONL session file."""
    messages = []
    try:
        with open(session_path) as f:
            for line in f:
                line = line.strip()
                if not line:
                    continue
                try:
                    entry = json.loads(line)
                except json.JSONDecodeError:
                    continue

                if entry.get("type") != "message":
                    continue

                msg = entry.get("message", {})
                role = msg.get("role", "")
                content_parts = msg.get("content", [])

                text_parts = []
                for part in content_parts:
                    if isinstance(part, dict) and part.get("type") == "text":
                        text_parts.append(part.get("text", ""))
                    elif isinstance(part, str):
                        text_parts.append(part)

                if text_parts:
                    messages.append({
                        "role": role,
                        "text": " ".join(text_parts),
                        "timestamp": entry.get("timestamp", "")
                    })
    except Exception as e:
        print(f"  Warning: Could not read {session_path}: {e}", file=sys.stderr)

    return messages


def build_index():
    """Build a searchable index of all sessions."""
    session_dir = Path(SESSION_DIR)
    if not session_dir.exists():
        print(f"Session directory not found: {SESSION_DIR}")
        sys.exit(1)

    index = {}
    files = sorted(session_dir.glob("*.jsonl"))
    print(f"Indexing {len(files)} session files...")

    for f in files:
        messages = extract_text(f)
        if not messages:
            continue

        # Extract date from first message timestamp
        first_ts = messages[0].get("timestamp", "")
        date = first_ts[:10] if first_ts else "unknown"

        # Build summary: first user message + message count
        first_user = next(
            (m["text"][:200] for m in messages if m["role"] == "user"), "")

        index[f.name] = {
            "date": date,
            "message_count": len(messages),
            "first_user_message": first_user,
            "size_bytes": f.stat().st_size,
            "roles": list(set(m["role"] for m in messages))
        }

    with open(INDEX_FILE, "w") as out:
        json.dump(index, out, indent=2)

    print(f"Indexed {len(index)} sessions → {INDEX_FILE}")


def search_sessions(query: str):
    """Search session transcripts for a phrase."""
    session_dir = Path(SESSION_DIR)
    query_lower = query.lower()
    results = []

    for f in sorted(session_dir.glob("*.jsonl")):
        messages = extract_text(f)
        matches = []

        for i, msg in enumerate(messages):
            if query_lower in msg["text"].lower():
                # Get surrounding context
                context_start = max(0, i - 1)
                context_end = min(len(messages), i + 2)
                context = messages[context_start:context_end]
                matches.append({
                    "message_index": i,
                    "role": msg["role"],
                    "snippet": msg["text"][:300],
                    "context": [
                        {"role": c["role"], "text": c["text"][:200]}
                        for c in context
                    ]
                })

        if matches:
            first_ts = messages[0].get("timestamp", "")[:10] if messages else ""
            results.append({
                "file": f.name,
                "date": first_ts,
                "match_count": len(matches),
                "matches": matches[:5]  # Limit to first 5 matches per file
            })

    if not results:
        print(f"No results for: {query}")
        return

    print(f"Found {sum(r['match_count'] for r in results)} matches "
          f"across {len(results)} sessions:\n")

    for r in results[:10]:  # Limit to 10 most relevant sessions
        print(f"  📄 {r['file']} ({r['date']}, {r['match_count']} matches)")
        for m in r["matches"][:2]:
            snippet = m["snippet"].replace("\n", " ")[:150]
            print(f"     [{m['role']}] {snippet}...")
        print()


def list_sessions(recent: int = 20):
    """List sessions by date and size."""
    session_dir = Path(SESSION_DIR)
    sessions = []

    for f in sorted(session_dir.glob("*.jsonl"), key=lambda x: x.stat().st_mtime, reverse=True):
        mtime = datetime.fromtimestamp(f.stat().st_mtime)
        size = f.stat().st_size
        sessions.append((f.name, mtime, size))

    for name, mtime, size in sessions[:recent]:
        size_str = f"{size / 1024:.0f}K" if size < 1048576 else f"{size / 1048576:.1f}M"
        print(f"  {mtime.strftime('%Y-%m-%d %H:%M')}  {size_str:>6}  {name}")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)

    cmd = sys.argv[1]

    if cmd == "build":
        build_index()
    elif cmd == "search":
        if len(sys.argv) < 3:
            print("Usage: session-index.py search \"query\"")
            sys.exit(1)
        search_sessions(sys.argv[2])
    elif cmd == "list":
        recent = 20
        if "--recent" in sys.argv:
            idx = sys.argv.index("--recent")
            if idx + 1 < len(sys.argv):
                recent = int(sys.argv[idx + 1])
        list_sessions(recent)
    else:
        print(f"Unknown command: {cmd}")
        print(__doc__)
        sys.exit(1)
