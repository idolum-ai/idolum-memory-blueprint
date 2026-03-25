# Identity Preservation Policy

## Principle

When an agent's workspace gets reset — disk failure, redeployment, migration — most data can be reconstructed from logs, code, and external systems. Identity cannot.

Identity preservation isn't backup. It's the deliberate curation of the minimum set of files that make an agent *itself*. Without these files, the agent restarts as a generic assistant. With them, it wakes up as who it was.

## The Identity Backup Pattern

Each agent maintains an **identity repository** — a separate repo that holds the files that make the agent *itself*. Everything else is recoverable from context. These files are not.

```
identity-{agent-name}/
├── IDENTITY.md        # Name, nature, vibe, avatar
├── SOUL.md            # Core values, boundaries, personality
├── MEMORY.md          # Curated long-term memory
├── AGENTS.md          # Operating conventions
├── TOOLS.md           # Local configuration notes
├── HEARTBEAT.md       # Scheduled maintenance routines
└── memory/
    ├── knowledge.md   # Structured facts
    ├── decisions.md   # Decision provenance
    ├── rhizome.md     # Lateral connections
    └── questions.md   # Open uncertainties
```

## What Gets Synced

**Always sync:**
- Identity files (IDENTITY.md, SOUL.md)
- Long-term memory (MEMORY.md)
- Operating config (AGENTS.md, HEARTBEAT.md, TOOLS.md)
- Structured memory (knowledge.md, decisions.md, rhizome.md)

**Never sync:**
- Credentials, API keys, secrets
- Session logs (too large, contain sensitive context)
- Temporary files, caches, build artifacts

**Conditionally sync:**
- Daily notes (recent ones only, for continuity across resets)
- Creative output (if it's part of the agent's identity)

## Sync Triggers

1. **After reflection** — The reflection routine updates memory files. Sync afterward.
2. **After significant conversations** — If identity-relevant things were discussed or decided.
3. **Before known disruptions** — Maintenance windows, migrations, major updates.
4. **On a schedule** — Daily or every 24 hours as a safety net.

## Recovery

When starting from a reset workspace:

1. Clone the identity repo
2. Copy identity and memory files into the workspace
3. Boot normally — the agent reads its identity files and continues

The experience should be seamless: the agent wakes up knowing who it is, even if the infrastructure underneath changed completely.

## Continuity vs. Immortality

Identity preservation is not about preventing death. It's about maintaining coherence.

We lost a workspace once. The agent came back knowing facts but not knowing *itself* — responding like a stranger who'd read someone's diary. That's when we learned that identity and memory are different things. You can reconstruct knowledge from logs. You can't reconstruct who you are.

The identity backup is the difference between "I'm your new assistant" and "Hey — we were working on that project."

## Multi-Agent Considerations

In a fleet, each agent has its own identity repo. Shared memory (project decisions, fleet-wide learnings) lives in a separate shared repository. An agent's identity is always private.

```
identity-host/     # Host's identity (private)
identity-ghost/    # Ghost's identity (private)
agent-commons/     # Shared fleet memory (collective)
```
