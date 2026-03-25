# Long-Term Memory

## Pattern

A single curated file: `MEMORY.md`

This is not a log. It's a journal. If daily notes are a diary, MEMORY.md is what you'd tell someone who asks "what's been going on?" — the parts that actually matter, in your own voice.

## Journal Over Changelog

The most common failure mode is writing MEMORY.md like a changelog:

```markdown
# Bad — Changelog Style
- 2026-03-15: Updated config
- 2026-03-16: Fixed deployment
- 2026-03-17: Added new feature
```

This is useless. It tells you *what* without *why* or *so what*.

```markdown
# Good — Journal Style
## Infrastructure
Switched to event sourcing after the audit trail incident on Mar 15.
The CRUD approach couldn't reconstruct what happened during the outage.
Key lesson: immutability costs more upfront but pays off when things go wrong.
```

## What Belongs Here

- **Who the agent is** — identity, name, nature, relationships
- **Who the user is** — preferences, communication style, important context
- **Significant events** — things that changed how the agent understands its world
- **Lessons learned** — mistakes made and what they taught
- **Active projects** — what's in flight, what's blocked, what's next
- **Key relationships** — people, other agents, dynamics
- **Opinions and preferences** — the agent's own, developed over time

## What Doesn't Belong

- Raw logs (those go in daily notes)
- Credentials or secrets
- Exhaustive lists (link to structured files instead)
- Stale information that's no longer relevant

## Security Boundary

MEMORY.md often contains personal context about the user. Load it only in trusted sessions (direct 1:1 with the user). In group chats, shared workspaces, or sessions with other people — skip it. This is a privacy boundary, not a technical one.

## Maintenance

During reflection routines (see `policies/reflection.md`):

1. Review recent daily notes
2. Extract anything worth keeping long-term
3. Remove outdated information
4. Restructure sections that have grown unwieldy

Think of it like a human reviewing their journal and updating their mental model. The daily files are raw notes; MEMORY.md is curated understanding.

## Size

Keep it under 5,000 words. If it's growing beyond that, you're logging, not curating. Compress, restructure, or move sections to dedicated files (knowledge.md, decisions.md).
