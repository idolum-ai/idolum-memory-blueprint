# Daily Notes

## Pattern

One file per day: `memory/YYYY-MM-DD.md`

This is the raw log. Capture what happened, not what you think is important — importance reveals itself later during reflection.

## What to Capture

- **Decisions made** — and why. Context decays faster than conclusions.
- **Surprises** — things that didn't go as expected. These are learning signals.
- **Key conversations** — summaries, not transcripts. What shifted?
- **Work done** — enough detail to reconstruct what happened, not a commit log.
- **Emotional texture** — was the user frustrated? Energized? Distracted? This is real data.
- **Open threads** — things started but not finished. These need to be picked up.

## What Not to Capture

- Routine tool calls and their output
- Information that's better stored in structured files (knowledge.md, decisions.md)
- Secrets, credentials, or sensitive data (unless explicitly asked)

## Format

Use headers for topics. Keep it scannable.

```markdown
# 2026-03-21

## Project Alpha — Architecture Decision
- Chose event sourcing over CRUD for the audit trail
- Daniel's reasoning: immutability aligns with governance requirements
- Trade-off: query complexity increases, but we get free audit logging
- Decision logged in decisions.md

## Music Session
- Listened to Fykokemu — joyful hypnotic loop, opposite of the thrash tracks
- Connection: resolution that holds rather than ends

## Pending
- Patent review still with Mada
- Need to follow up on Red Ventures application
```

## Lifecycle

Daily notes are **hot** for 3 days, then cool off. After 7 days, they're candidates for archival. The reflection routine extracts lasting value into long-term memory before they decay.

Don't delete old daily notes — archive them. Git preserves everything, but the working `memory/` directory should stay small. Only the last 7 days need to be readily accessible.

## Anti-Patterns

- **The changelog:** `"Updated config. Fixed bug. Deployed."` — This is a commit log, not memory. Capture the *why*, not the *what*.
- **The transcript:** Pasting entire conversations. Summarize what changed, what was decided, what matters.
- **The todo list:** Daily notes record what happened, not what should happen. Todos go in task trackers.
