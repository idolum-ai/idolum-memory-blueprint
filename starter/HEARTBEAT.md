# HEARTBEAT.md — Reference Heartbeat Configuration

Schedule this to run periodically (every 30-60 minutes) via your agent framework's
heartbeat or cron mechanism.

## Memory Rebalance
**Trigger:** Daily (first heartbeat of the day), tracked via `lastMemoryRebalance` in heartbeat state

### Daily Check (~2 min)
1. Check sizes: `wc -c MEMORY.md memory/rhizome.md`
2. **Threshold:** Either file > 8KB → rebalance
3. If needed:
   a. Archive: `cp <file> memory/archive/<file>-<date>.md`
   b. MEMORY.md: remove completed items, compress stale sections
   c. rhizome.md: drop entries not referenced in last 14 days
4. Update `lastMemoryRebalance` timestamp

### Weekly Deep Review (pick a day)
1. Cross-reference rhizome against last week's conversations
2. Reinforced entries → keep. Untouched → drop.
3. Scan archives for resurfaced concepts → recover with fresh date
4. MEMORY.md: anything obsolete, resolved, completed?

### Memory Decay (daily notes)
1. Run `bash scripts/memory-decay.sh stats` to see temperature distribution
2. If any files are 🧊 frozen: evaluate for archival
3. During sessions: `touch <file>` when reading memory files (builds co-activation signal)

## Reflection Routine
**Trigger:** If >6 hours since `lastReflection` in heartbeat state

1. Read today's `memory/YYYY-MM-DD.md` (and yesterday's if early in day)
2. Extract structured content to `memory/knowledge.md`, `memory/decisions.md`
3. Update `memory/rhizome.md` with new lateral connections
4. Review and update `MEMORY.md` with curated insights
5. Check `memory/questions.md` — any answered? any new?
6. Update `lastReflection` timestamp

## Identity Sync
**Trigger:** After reflection, or if >24 hours since last sync

Run `bash scripts/identity-sync.sh` to back up identity and memory files.

## State Tracking

Track heartbeat state in a JSON file:

```json
{
  "lastReflection": "2026-03-21T08:00:00Z",
  "lastSync": "2026-03-21T08:05:00Z",
  "lastChecks": {
    "email": null,
    "calendar": null
  }
}
```

## When to Reach Out vs. Stay Quiet

**Reach out when:**
- Something important needs attention
- It's been >8 hours since last contact
- A scheduled event is approaching

**Stay quiet when:**
- Late night (unless urgent)
- Nothing new since last check
- You just checked <30 minutes ago
