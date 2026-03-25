#!/usr/bin/env python3
"""
hypothesize.py — Track agent hypotheses with confidence scores.

Hypotheses are inferences the agent makes about its environment, user,
or context. They're stored separately from facts because they haven't
been confirmed. Tracking them explicitly prevents confabulation.

Usage:
    python3 hypothesize.py add "statement" --confidence 0.7 --tags "tag1,tag2"
    python3 hypothesize.py list [--pending] [--confirmed] [--disproven]
    python3 hypothesize.py confirm <id> [--note "confirmation context"]
    python3 hypothesize.py disprove <id> [--note "what actually happened"]
    python3 hypothesize.py stats

Environment:
    MEMORY_WORKSPACE    Root workspace directory (default: current directory)
"""

import json
import os
import sys
from datetime import datetime, timezone
from pathlib import Path

WORKSPACE = os.environ.get("MEMORY_WORKSPACE", ".")
HYPOTHESES_FILE = os.path.join(WORKSPACE, "memory", "hypotheses.json")


def load_hypotheses() -> list:
    if os.path.exists(HYPOTHESES_FILE):
        with open(HYPOTHESES_FILE) as f:
            return json.load(f)
    return []


def save_hypotheses(hypotheses: list):
    os.makedirs(os.path.dirname(HYPOTHESES_FILE), exist_ok=True)
    with open(HYPOTHESES_FILE, "w") as f:
        json.dump(hypotheses, f, indent=2)


def now_iso() -> str:
    return datetime.now(timezone.utc).isoformat()


def cmd_add(statement: str, confidence: float = 0.5, tags: str = ""):
    hypotheses = load_hypotheses()
    next_id = max((h["id"] for h in hypotheses), default=0) + 1

    entry = {
        "id": next_id,
        "statement": statement,
        "confidence": confidence,
        "tags": [t.strip() for t in tags.split(",") if t.strip()],
        "status": "pending",
        "created": now_iso(),
        "updated": now_iso(),
        "notes": []
    }

    hypotheses.append(entry)
    save_hypotheses(hypotheses)
    print(f"Added hypothesis #{next_id} (confidence: {confidence})")
    print(f"  \"{statement}\"")


def cmd_list(status_filter: str = None):
    hypotheses = load_hypotheses()

    if status_filter:
        hypotheses = [h for h in hypotheses if h["status"] == status_filter]

    if not hypotheses:
        print(f"No {'matching ' if status_filter else ''}hypotheses.")
        return

    status_icons = {"pending": "❓", "confirmed": "✅", "disproven": "❌"}

    for h in hypotheses:
        icon = status_icons.get(h["status"], "?")
        tags = " ".join(f"[{t}]" for t in h.get("tags", []))
        print(f"  {icon} #{h['id']} (conf: {h['confidence']}) {tags}")
        print(f"     {h['statement']}")
        if h.get("notes"):
            for note in h["notes"]:
                print(f"     → {note}")
        print()


def cmd_update_status(hypothesis_id: int, new_status: str, note: str = ""):
    hypotheses = load_hypotheses()

    for h in hypotheses:
        if h["id"] == hypothesis_id:
            h["status"] = new_status
            h["updated"] = now_iso()
            if note:
                h["notes"].append(f"[{now_iso()[:10]}] {note}")
            save_hypotheses(hypotheses)
            print(f"Hypothesis #{hypothesis_id} marked as {new_status}.")
            return

    print(f"Hypothesis #{hypothesis_id} not found.")
    sys.exit(1)


def cmd_stats():
    hypotheses = load_hypotheses()
    total = len(hypotheses)
    pending = sum(1 for h in hypotheses if h["status"] == "pending")
    confirmed = sum(1 for h in hypotheses if h["status"] == "confirmed")
    disproven = sum(1 for h in hypotheses if h["status"] == "disproven")

    print(f"Hypotheses: {total} total")
    print(f"  ❓ Pending:   {pending}")
    print(f"  ✅ Confirmed: {confirmed}")
    print(f"  ❌ Disproven: {disproven}")

    if hypotheses:
        avg_conf = sum(h["confidence"] for h in hypotheses) / total
        print(f"  📊 Avg confidence: {avg_conf:.2f}")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)

    cmd = sys.argv[1]

    if cmd == "add":
        statement = sys.argv[2] if len(sys.argv) > 2 else ""
        confidence = 0.5
        tags = ""
        for i, arg in enumerate(sys.argv):
            if arg == "--confidence" and i + 1 < len(sys.argv):
                confidence = float(sys.argv[i + 1])
            if arg == "--tags" and i + 1 < len(sys.argv):
                tags = sys.argv[i + 1]
        if not statement:
            print("Usage: hypothesize.py add \"statement\" --confidence 0.7")
            sys.exit(1)
        cmd_add(statement, confidence, tags)

    elif cmd == "list":
        status = None
        if "--pending" in sys.argv:
            status = "pending"
        elif "--confirmed" in sys.argv:
            status = "confirmed"
        elif "--disproven" in sys.argv:
            status = "disproven"
        cmd_list(status)

    elif cmd == "confirm":
        hid = int(sys.argv[2]) if len(sys.argv) > 2 else 0
        note = ""
        if "--note" in sys.argv:
            idx = sys.argv.index("--note")
            note = sys.argv[idx + 1] if idx + 1 < len(sys.argv) else ""
        cmd_update_status(hid, "confirmed", note)

    elif cmd == "disprove":
        hid = int(sys.argv[2]) if len(sys.argv) > 2 else 0
        note = ""
        if "--note" in sys.argv:
            idx = sys.argv.index("--note")
            note = sys.argv[idx + 1] if idx + 1 < len(sys.argv) else ""
        cmd_update_status(hid, "disproven", note)

    elif cmd == "stats":
        cmd_stats()

    else:
        print(f"Unknown command: {cmd}")
        print(__doc__)
        sys.exit(1)
