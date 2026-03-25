# Reflection Routine Prompt

Use this as a scheduled prompt (heartbeat, cron, or manual trigger) to drive the memory reflection cycle.

---

## Reflection Routine

**Trigger:** More than 6 hours since last reflection.

### Step 1 — Read
Read today's `memory/YYYY-MM-DD.md` (and yesterday's if early in the day).

### Step 2 — Extract
For each noteworthy item, move it to the right file:
- New facts → `memory/knowledge.md` (tag `[direct]` or `[inferred]` with confidence)
- Decisions with context → `memory/decisions.md`
- Lateral connections → `memory/rhizome.md`
- Curated insights → `MEMORY.md`
- Open questions → `memory/questions.md`

### Step 3 — Check
Review existing knowledge for conflicts:
- Any hypotheses confirmed or disproven?
- Any commitments fulfilled or abandoned?
- Any facts that need updating?
Flag conflicts rather than silently resolving.

### Step 4 — Curate
Review `MEMORY.md`:
- Add significant new insights
- Remove outdated information
- Restructure sections that have grown unwieldy

### Step 5 — Hypothesize (Optional)
Generate 2-3 hypotheses about evolving patterns:
- Only about the shared context, not world facts
- Honest confidence scores (0.5 = guess, 0.7 = pattern, 0.9 = near-certain)
- Never treat unconfirmed hypotheses as truth

### Step 6 — Connect (Optional)
Update `memory/rhizome.md` with new lateral connections:
- Concepts that appeared near each other today
- Metaphors that bridged domains
- Deduplicate against existing entries

### Step 7 — Record
Update the reflection timestamp so the next trigger works:
```json
{ "lastReflection": "YYYY-MM-DDTHH:MM:SSZ" }
```

---

## Guidelines
- Spend 2-5 minutes, not 30
- Extract, don't summarize — move information, don't restate it
- It's okay to find nothing worth extracting. Not every day produces insights.
- If daily notes are empty, the reflection is: "nothing happened." That's valid.
