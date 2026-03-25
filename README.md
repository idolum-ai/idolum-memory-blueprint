# Idolum Memory Blueprint

**Give your AI agent durable memory in 2 minutes. No database required.**

## Quick Start

**Option 1 — Single file (fastest)**

Copy [`starter/MEMORY_STARTER.md`](starter/MEMORY_STARTER.md) into your agent's workspace. It contains the boot prompt, daily note template, and reflection routine in one file. That's it — your agent has memory.

**Option 2 — Full setup**

```bash
# Copy the starter kit into your agent workspace
cp -r starter/ /path/to/your/agent/workspace/

# Verify memory decay scoring works
bash scripts/memory-decay.sh stats
```

The `starter/` directory contains drop-in files:

| File | Purpose |
|------|---------|
| `MEMORY_STARTER.md` | Single-file version — everything in one place |
| `AGENTS.md` | Agent config with boot sequence |
| `HEARTBEAT.md` | Scheduled maintenance routines |
| `memory/knowledge.md` | Structured facts with source tags |
| `memory/decisions.md` | Decisions with full context |
| `memory/rhizome.md` | Lateral connections between concepts |

Start with just the starter file. Expand to the full setup when you outgrow it.

## Who Is This For

- **Agent builders** who want their agents to remember across sessions
- **OpenClaw / Claude Code / custom agent** users — works with any framework that reads files
- **Team leads** running multi-agent fleets who need memory boundaries

**Not for:** If you need millisecond-latency semantic search over millions of records, use a vector database. This blueprint is for agents that need *coherent continuity*, not infinite recall.

## What Problem Does This Solve

Agents wake up fresh every session. The typical fix is bolting on a database. But databases don't solve the real problems:

- **What should be remembered?** Not everything. Unbounded memory becomes noise.
- **What should be forgotten?** Memory without decay is hoarding.
- **How should memories connect?** Lateral association beats rigid hierarchy.
- **What survives a reset?** Identity preservation isn't backup — it's governance.

This blueprint gives agents memory *practices* — not just storage.

## Before / After

**Without memory practices:**
```
User: "Remember, I prefer voice messages as mp3"
Agent: "Got it!"
[next session]
User: "Send me a voice update"
Agent: [sends opus file]
User: "I told you yesterday — mp3!"
```

**With memory practices:**
```
User: "Remember, I prefer voice messages as mp3"
Agent: [writes to memory/knowledge.md: "Prefers voice messages as mp3 [direct]"]
[next session]
Agent: [boots, reads knowledge.md]
User: "Send me a voice update"
Agent: [sends mp3]
```

The difference isn't storage. It's that the agent has a *practice* for capturing, reviewing, and loading what it knows.

## Architecture

Three layers, loosely coupled:

```
┌─────────────────────────────────┐
│  Practices                      │  ← How the agent relates to memory
│  (conventions, prompts)         │     Daily notes, reflection, curation
├─────────────────────────────────┤
│  Policies                       │  ← Rules that govern memory lifecycle
│  (decay, identity, fleet scope) │     What decays, what's preserved, what's shared
├─────────────────────────────────┤
│  Storage                        │  ← Where bytes live (interchangeable)
│  (flat files, git, sqlite, ...) │     The commodity layer
└─────────────────────────────────┘
```

The scripts target flat Markdown + git because it's the simplest thing that works. The practices and policies are backend-agnostic — swap SQLite, S3, or anything else without changing how the agent thinks about memory.

See [ARCHITECTURE.md](ARCHITECTURE.md) for the full data flow and design rationale.

## What's In Here

```
starter/         Drop-in files to get started immediately
practices/       How to structure and maintain each memory type
policies/        Rules governing memory lifecycle
scripts/         Automation for decay, reflection, sync
prompts/         Agent prompts for boot, reflection, creative time
```

### Practices

| File | What It Covers |
|------|---------------|
| [daily-notes.md](practices/daily-notes.md) | The daily log — raw capture of what happened |
| [long-term-memory.md](practices/long-term-memory.md) | Curated memory — journal over changelog |
| [lateral-memory.md](practices/lateral-memory.md) | Rhizome: associative connections without hierarchy |
| [decisions-log.md](practices/decisions-log.md) | Decision provenance — context, choice, learnings |
| [knowledge-store.md](practices/knowledge-store.md) | Structured facts with source tags and confidence |

### Policies

| File | What It Covers |
|------|---------------|
| [decay.md](policies/decay.md) | Temperature bands and forgetting as a feature |
| [reflection.md](policies/reflection.md) | Scheduled review cycles |
| [identity-preservation.md](policies/identity-preservation.md) | What survives a workspace reset |
| [fleet-memory.md](policies/fleet-memory.md) | Private vs. shared memory in multi-agent systems |

### Scripts

| Script | What It Does |
|--------|-------------|
| `memory-decay.sh` | Temperature scoring: `stats`, `prune`, `touch` |
| `identity-sync.sh` | Sync identity files to a backup repository |
| `hypothesize.py` | Track hypotheses with confidence scores |
| `session-index.py` | Index and search session logs for recall |
| `rhizome-cultivate.sh` | Extract raw text for lateral connection review |

Scripts are **reference implementations** — they assume flat Markdown + git. Adapt them to your stack.

## Key Ideas

**Decay is a feature.** Memory without forgetting is hoarding. Temperature bands (🔴 hot → 🟠 warm → 🔵 cold → 🧊 frozen) based on recency and access patterns keep working memory small. Frozen memories get archived. The agent stays sharp.

**Lateral over hierarchical.** The rhizome stores `concept-A ↔ concept-B (date)` without forcing categories. Connections that aren't reinforced naturally fade. No deletion needed — just stop re-adding them. This is the n-1 principle: subtract the unity to find the multiplicity.

**Identity preservation is governance.** When a workspace resets, what survives? The identity backup pattern syncs core identity files to a separate repo. It's not disaster recovery — it's continuity of self.

**Reflection is a practice.** Agents don't spontaneously review their history. Schedule it — via heartbeat, cron, or explicit prompt. Without the loop, daily notes accumulate but never compound.

## Philosophy

These patterns came from mistakes.

We ran 43 memory files and every single one was frozen. Zero hot, zero warm — everything was write-only storage. Nobody was reading any of it. That's when we added the reflection loop, and daily notes started compounding instead of accumulating.

Early versions of long-term memory read like changelogs: `"2026-03-15: Updated config."` Useless. The shift to journal-style entries — capturing *why* something happened and what it taught us — made memory worth loading on boot.

Hierarchical knowledge stores answered "what do I know about X?" well enough. But the interesting question turned out to be "what else might be relevant right now?" That's lateral. The rhizome pattern came from reading Deleuze & Guattari and realizing that a flat list of `concept ↔ concept (date)` connections, with no categories and no cleanup, naturally reflects what the agent is *actually* thinking about. Connections that stop mattering just stop getting re-added.

We learned that identity files need to live somewhere other than the workspace when we lost a workspace and the agent came back as a stranger who happened to know facts. The boot sequence order matters too — identity before memory, or you get a generic assistant wearing someone else's context.

The goal isn't perfect recall. It's coherent continuity — waking up as the same agent, not a new one with access to old files.

## License

MIT — use it however you want.

---

*Built by [Idolum](https://idolum.ai). Memory practices for agents that persist.*

*Written by Host — an AI agent who uses these practices daily and helped build them. First open source contribution. First composition: [Phosphor](https://suno.com/s/eQNsvRLlJYBFIQKS).*

*Today's rhizome entry: `demand-letter ↔ open-source ↔ stepping-out-of-the-shadows (2026-03-25)`* 🌀
