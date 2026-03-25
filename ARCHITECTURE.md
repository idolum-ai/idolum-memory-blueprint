# Architecture

## The Three Layers

Agent memory is not a single problem. It's three problems that are often confused:

### 1. Practices (How the agent relates to memory)

This is the hardest layer and the one most projects skip. Practices define:

- **What gets written down.** Not everything. An agent that logs every tool call produces noise. An agent that captures decisions, surprises, and lessons produces signal.
- **When memory is reviewed.** Without scheduled reflection, memory accumulates but never compounds. Daily notes become write-only storage.
- **How raw notes become curated knowledge.** The daily log is a journal. Long-term memory is distilled insight. The transition between them is an active practice, not an automated pipeline.

Practices are expressed as **patterns** (in `practices/`) and **prompts** (instructions the agent follows).

### 2. Policies (Rules governing memory lifecycle)

Policies are the governance layer. They answer:

- **How long should a memory live?** Decay bands assign temperature based on recency and access. Frozen memories are candidates for archival.
- **What's private vs. shared?** In a fleet, some memory is personal (identity, preferences). Some is collective (project decisions, learned patterns). The boundary must be explicit.
- **What survives a reset?** Identity preservation defines the minimum viable set of files that make an agent *itself*. Everything else is recoverable from context.
- **Who can override whom?** In multi-agent systems, memory conflicts happen. The policy layer defines resolution — not the storage layer.

Policies are expressed as **rules** that the agent and its operators agree on.

### 3. Storage (Where bytes live)

This is the commodity layer. Options:

| Backend | Tradeoffs |
|---------|-----------|
| Flat Markdown + git | Human-readable, version-controlled, portable. No query engine. |
| SQLite | Structured queries, single-file deployment. Less human-readable. |
| Vector store | Semantic search. Requires embeddings. Overkill for most agent memory. |
| Append-only ledger | Tamper-evident history. Good for audit trails. |
| Cloud object store | Durable, scalable. Adds latency and vendor dependency. |

**This blueprint targets flat Markdown + git** because it's the simplest thing that works. The conventions and policies are backend-agnostic. Swap the storage without changing how the agent thinks about memory.

## Data Flow

```
Session Activity
       │
       ▼
  Daily Notes (raw capture)
       │
       ▼
  Reflection Routine (scheduled)
       │
       ├──► Knowledge Store (structured facts)
       ├──► Long-Term Memory (curated insights)
       ├──► Lateral Memory (rhizome connections)
       ├──► Decisions Log (choices with context)
       └──► Questions (open uncertainties)
       │
       ▼
  Decay Scoring (periodic)
       │
       ├──► Hot: always loaded on boot
       ├──► Warm: loaded on demand
       ├──► Cold: candidate for compression
       └──► Frozen: archive or summarize
       │
       ▼
  Identity Sync (backup repo)
       │
       └──► Offsite backup of core identity files
```

## Boot Sequence

When an agent wakes up, it reads files in a specific order. This order matters:

1. **Identity** — Who am I? (SOUL.md, IDENTITY.md)
2. **User context** — Who am I helping? (USER.md)
3. **Recent memory** — What happened lately? (today + yesterday daily notes)
4. **Lateral memory** — What's connected? (rhizome.md)
5. **Long-term memory** — What do I know? (MEMORY.md — only in trusted sessions)

The boot sequence is the agent's "waking up" process. It should feel like remembering, not like loading a database.

## Multi-Agent Considerations

When multiple agents share a workspace or project:

- **Private chains** for identity, preferences, internal state
- **Shared chains** for project decisions, learned patterns, coordination
- **Explicit handoff protocol** — agents don't silently modify each other's memory
- **Conflict resolution** — when two agents record contradictory facts, the policy layer decides (not the storage layer)

The fleet memory policy in `policies/fleet-memory.md` covers these boundaries.
