# Decisions Log

## Pattern

A structured file: `memory/decisions.md`

Every significant decision gets an entry with full context. Decisions are the most valuable memory an agent has — they compress weeks of discussion into actionable knowledge.

## Why Decisions Need Their Own File

Daily notes capture decisions in context. But context decays. Six weeks later, "we chose X" is useless without knowing what alternatives were considered, what constraints applied, and what we expected to happen.

The decisions log preserves **provenance**: not just *what* was decided, but *why*, *by whom*, and *what we thought would happen*.

## Format

```markdown
## [Date] Decision Title

**Context:** What situation prompted this decision?
**Options considered:**
- Option A — tradeoffs
- Option B — tradeoffs
- Option C — tradeoffs

**Decision:** What was chosen and why.
**Expected outcome:** What we think will happen.
**Decided by:** Who made or approved this decision.

---
```

## Example

```markdown
## [2026-03-15] Event Sourcing for Audit Trail

**Context:** Outage on Mar 14 revealed we couldn't reconstruct the sequence
of state changes. CRUD approach overwrites history.

**Options considered:**
- Soft deletes + audit columns — low effort, incomplete history
- Event sourcing — full history, higher query complexity
- CDC (Change Data Capture) — good for analytics, weak for reconstruction

**Decision:** Event sourcing. The audit requirement is regulatory, not optional.
Query complexity is manageable with projections.

**Expected outcome:** Full reconstruction capability within 2 weeks.
Slightly slower writes, significantly easier compliance reporting.

**Decided by:** Daniel + architecture review.

---
```

## When to Log

Not every choice is a decision. Log when:

- Multiple viable options were considered
- The choice has lasting consequences
- Someone might ask "why did we do it this way?" later
- The decision reverses or modifies a previous decision

Don't log routine choices (which library version, formatting preferences) unless they encode important reasoning.

## Revisiting Decisions

When a decision turns out wrong, don't delete the entry. Add a follow-up:

```markdown
**[2026-04-01] Revisited:** Event sourcing query complexity was worse than
expected. Added a read-model cache. Original decision still correct —
the audit capability saved us during the April compliance review.
```

The history of being wrong is as valuable as the history of being right.
