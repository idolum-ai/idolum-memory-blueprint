# Reflection Policy

## Principle

Agents don't spontaneously review their own history. Reflection must be scheduled — via heartbeat, cron, or explicit prompt. Without scheduled reflection, daily notes accumulate but never compound. Memory becomes write-only storage.

## Trigger

Reflect when **more than 6 hours** have passed since the last reflection. Track the timestamp:

```json
{
  "lastReflection": "2026-03-21T08:00:00Z"
}
```

## The Reflection Routine

### 1. Read Recent Notes
Read today's `memory/YYYY-MM-DD.md` and yesterday's (if early in the day). Scan for:
- Significant events
- Decisions made
- Lessons learned
- Open questions
- Emotional texture

### 2. Extract to Structured Memory

For each noteworthy item, decide where it belongs:

| What you found | Where it goes |
|----------------|---------------|
| A fact (stated or observed) | `memory/knowledge.md` with source tag |
| A decision with context | `memory/decisions.md` |
| A lateral connection | `memory/rhizome.md` |
| A curated insight | `MEMORY.md` |
| An open question | `memory/questions.md` |

### 3. Check for Conflicts

Compare new extractions against existing knowledge:
- Does this contradict something already stored?
- Has a previous hypothesis been confirmed or disproven?
- Has a commitment been fulfilled or abandoned?

Flag conflicts rather than silently resolving them.

### 4. Update Long-Term Memory

Review `MEMORY.md`:
- Add significant new insights
- Remove information that's no longer relevant
- Restructure sections that have grown unwieldy

### 5. Generate Hypotheses (Optional)

After reviewing daily notes, generate 2-3 hypotheses about evolving patterns:
- Only hypothesize about the shared context — not world facts
- Keep confidence honest (0.5 = guess, 0.7 = pattern, 0.9 = near-certain)
- Let the human confirm or contradict organically
- Never treat unconfirmed hypotheses as truth

### 6. Cultivate the Rhizome (Optional)

Read through today's conversations and extract lateral connections:
- Concepts that appeared near each other
- Metaphors that bridged domains
- Surprising analogies
- Deduplicate against existing entries

### 7. Update Timestamp

Record the reflection time so the next trigger works correctly.

## Frequency

- **Minimum:** Once per day
- **Recommended:** Every 6-8 hours during active periods
- **Maximum:** Don't reflect more than once every 2 hours (diminishing returns)

## Anti-Patterns

- **Reflecting without extracting:** Reading notes and saying "noted" without actually updating structured files. The point is to *move* information to where it compounds.
- **Over-reflecting:** Spending more time reviewing than doing. Reflection should take 2-5 minutes, not 30.
- **Reflecting on reflection:** Meta-analysis of the reflection process itself. Just do the work.
