# Memory Decay Policy

## Principle

Not everything should be remembered. Memory without forgetting is hoarding. An agent with perfect recall of every session becomes slow, confused, and unable to distinguish signal from noise.

Decay is a feature, not a bug.

## Temperature Bands

Memory files are scored by recency and access patterns:

| Band | Age | Behavior |
|------|-----|----------|
| 🔴 Hot | ≤ 3 days | Always loaded on boot |
| 🟠 Warm | ≤ 14 days | Loaded on demand |
| 🔵 Cold | ≤ 30 days | Candidate for compression |
| 🧊 Frozen | > 30 days | Archive or summarize to one line |

## Scoring

Temperature is determined by two signals:

1. **Last modified time** — When was this file last written to?
2. **Co-activation** — Was this file read during a session? (Track via `touch` on read.)

A file that was written 20 days ago but read today is warm, not cold. Access patterns matter more than creation date.

## Decay Actions

### Hot → Warm (automatic)
No action needed. Files naturally cool off as days pass.

### Warm → Cold (during reflection)
Review the file. Is there anything worth extracting into long-term memory or the knowledge store? If yes, extract it. The daily note can then cool further without losing value.

### Cold → Frozen (during weekly archive)
Add a one-line summary to `memory/archive-index.md`:
```
2026-02-15 — ATP reading session, rhizome concept introduced, first lateral memory entry
```
Move the file to `memory/archive/` or leave it in place. Either way, it's no longer part of the working set.

### Frozen → Deleted
Don't delete. Git preserves everything. Frozen files just aren't loaded or referenced. They exist in history if needed.

## Decay as Composting

A daily note decays, but its nutrients — decisions, lessons, connections — get extracted into richer soil (MEMORY.md, knowledge.md, rhizome.md) before the source material breaks down.

We learned this the hard way: 43 memory files, all frozen, none being read. The working memory was technically large and practically empty. Now we extract before things cool off, and the working set stays small and alive.

## Rebalance Cycle

Decay applies not just to daily notes but to the curated files themselves. MEMORY.md and rhizome.md grow continuously as agents extract and connect — without a size gate, they eventually bloat boot context and slow down every session.

**Daily (heartbeat):** Check `wc -c MEMORY.md memory/rhizome.md`. If either exceeds ~8KB, archive and prune.

**Weekly (deep review):**
1. Cross-reference rhizome entries against the last week of daily notes and conversations
2. Entries reinforced → keep (optionally refresh date)
3. Entries untouched → drop (safe in archive)
4. Scan archives for concepts that resurfaced → recover with fresh date
5. MEMORY.md: audit for obsolete, resolved, or completed items

**Recovery protocol:** Archives in `memory/archive/` are a retrieval pool, not just backups. If a pruned topic comes up in conversation, check the archive before answering. Re-adding recovered entries with current dates proves reinforcement — the forgetting system working as designed.

## Implementation

See `scripts/memory-decay.sh` for automated temperature scoring.

Run `stats` periodically to see distribution:
```bash
./scripts/memory-decay.sh stats
```

Run `prune` to identify frozen candidates:
```bash
./scripts/memory-decay.sh prune
```

## Tuning

The default bands (3/14/30 days) work for agents with daily interaction. Adjust for your cadence:

- **High-frequency agents** (multiple sessions/day): Tighten bands (1/7/14)
- **Low-frequency agents** (weekly interaction): Loosen bands (7/30/90)
- **Project-scoped agents** (burst activity): Use project milestones instead of calendar time
