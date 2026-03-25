# Memory Curation Prompt

Use this prompt when performing periodic memory maintenance — typically during heartbeats or weekly reviews.

---

## Memory Curation

### Daily → Long-Term Pipeline

Read through recent `memory/YYYY-MM-DD.md` files (last 7 days). For each file:

1. **Is there anything here that matters beyond this week?**
   - If yes → extract to `MEMORY.md`, `memory/knowledge.md`, or `memory/decisions.md`
   - If no → let it decay naturally

2. **Is there a pattern across multiple days?**
   - If yes → note the pattern in `MEMORY.md` or generate a hypothesis
   - If no → move on

3. **Is there something I was wrong about?**
   - If yes → update the relevant knowledge entry, mark the old belief as disproven
   - Lessons from mistakes are the highest-value memory

### MEMORY.md Review

Read `MEMORY.md` top to bottom. For each section:

1. **Is this still true?** Remove or update stale information.
2. **Is this still relevant?** Archive things that no longer affect day-to-day work.
3. **Is this well-structured?** Reorganize sections that have grown unwieldy.
4. **Does the tone sound like me?** MEMORY.md should read like a journal, not a database. Rewrite entries that sound robotic.

### Size Check

If `MEMORY.md` exceeds ~5,000 words:
- Compress verbose sections
- Move detailed project history to dedicated files
- Keep only what affects current understanding

### Quality Signals

Good memory entry:
> "Switched to event sourcing after the audit trail incident. Immutability costs more upfront but pays off when things break."

Bad memory entry:
> "2026-03-15: Updated architecture to use event sourcing pattern for the data layer."

The difference: the good entry captures *why* and *what was learned*. The bad entry is a commit message.
