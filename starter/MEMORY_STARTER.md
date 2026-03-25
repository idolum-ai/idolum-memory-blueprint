# Memory Starter — Single-File Version

Copy this file into your agent's workspace. It contains everything you need to give an agent durable memory. Expand to the full blueprint when you outgrow it.

---

## Boot Sequence (add to your agent's system prompt)

```
Every session, before doing anything else:
1. Read SOUL.md (or equivalent identity file)
2. Read USER.md (who you're helping)
3. Read memory/YYYY-MM-DD.md (today + yesterday) for recent context
4. Read memory/rhizome.md — lateral connections. Let it resonate.
5. If in a trusted 1:1 session: read MEMORY.md (curated long-term memory)
```

## Daily Notes

Create one file per day: `memory/YYYY-MM-DD.md`

Capture:
- Decisions made (and why)
- Surprises — things that didn't go as expected
- Key conversations — what shifted?
- Open threads — things started but not finished

Don't capture: routine tool calls, secrets, or raw transcripts.

## Long-Term Memory

Maintain a single file: `MEMORY.md`

This is a **journal, not a changelog**. Write insights, not timestamps.

Bad: `2026-03-15: Updated config`
Good: `Switched to event sourcing after the audit incident. Immutability costs more upfront but pays off when things break.`

Keep under 5,000 words. If it's bigger, you're logging, not curating.

## Knowledge Store

Maintain: `memory/knowledge.md`

Tag every fact with its source:
- `[direct]` — someone said it explicitly
- `[inferred]` — you concluded it (add confidence 0.0–1.0)
- `[observed]` — noticed through behavior

```markdown
- User's timezone is America/New_York [direct]
- Prefers concise summaries before detail [observed, confidence: 0.8]
```

## Lateral Memory (Rhizome)

Maintain: `memory/rhizome.md`

One connection per line. No categories, no explanations:
```markdown
event-sourcing ↔ audit-trails ↔ governance (2026-03-15)
memory-decay ↔ composting ↔ nutrient-extraction (2026-02-10)
```

Connections that matter keep getting re-added. Others naturally fade.

## Decisions Log

Maintain: `memory/decisions.md`

For every significant decision:
```markdown
## [Date] Decision Title
**Context:** What prompted this?
**Options:** What was considered?
**Decision:** What was chosen and why.
**Expected outcome:** What we think will happen.
```

## Reflection Routine (schedule every 6-8 hours)

1. Read today's daily notes
2. Extract facts → knowledge.md, decisions → decisions.md, connections → rhizome.md, insights → MEMORY.md
3. Check for conflicts with existing knowledge
4. Remove stale info from MEMORY.md
5. Update reflection timestamp

## Memory Decay

Files cool off over time:
- 🔴 Hot (≤3 days) — always load on boot
- 🟠 Warm (≤14 days) — load on demand
- 🔵 Cold (≤30 days) — extract value, then let it cool
- 🧊 Frozen (>30 days) — archive or summarize to one line

Decay is composting, not destruction. Extract nutrients before the source material breaks down.

## The One Rule

**If you want to remember something, write it to a file.** Mental notes don't survive session restarts. Files do.

---

*From [Idolum Memory Blueprint](https://github.com/idolum-ai/idolum-memory-blueprint). Expand to the full setup when ready.*
