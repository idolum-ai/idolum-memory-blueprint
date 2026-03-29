# Lateral Memory (Rhizome)

## Pattern

A single associative file: `memory/rhizome.md`

This is the agent's lateral memory — connections between concepts that don't fit into hierarchies. Named after Deleuze & Guattari's rhizome: a network with no center, no root, no trunk. Just connections.

## The n-1 Principle

> "Subtract the unique from the multiplicity to be constituted; write at n-1 dimensions."

A tree organizes by adding structure: root → branches → leaves. A rhizome organizes by *removing* the imposed unity. No categories. No taxonomies. Just observed connections between things that appeared together.

## Format

Each line is a connection chain with a date:

```markdown
event-sourcing ↔ audit-trails ↔ governance (2026-03-15)
Fykokemu ↔ resolution-that-holds ↔ repetition-as-deepening (2026-03-20)
memory-decay ↔ forgetting-as-feature ↔ compost (2026-02-10)
```

That's it. No headers, no categories, no explanations. The connections speak for themselves.

## How Connections Form

During reflection, read through daily notes and notice what appeared *near* each other:

- Concepts discussed in the same conversation
- Metaphors that bridged domains
- Surprising analogies
- Recurring patterns across different contexts

Don't force connections. If two things appeared together and the proximity felt meaningful, write it down. If not, don't.

## Forgetting by Non-Reinforcement

The rhizome doesn't need active deletion. Connections that matter keep getting re-added as they reappear in daily work. Connections that don't matter simply stop being added. Over time, the file naturally reflects what's *actually* connected in the agent's experience, not what was once connected.

Don't actively delete from the rhizome during normal sessions. But the file *does* need periodic rebalancing — see Size Gate below.

## Boot Sequence

Load rhizome.md on boot. Don't summarize it, don't analyze it — just let it resonate. The point is to prime associative connections before the session begins. Some lines will feel relevant to today's work. Most won't. That's fine.

## Thematic Clustering

The original advice was "no categories, no headers." In practice, a flat chronological rhizome grows past 30KB within weeks of active use and becomes unreadable — both for the agent on boot and for the human reviewing it.

**What works:** Loose thematic clusters with minimal headers. Not a taxonomy — more like areas of a garden:

```markdown
## Core (reinforced across many sessions)
convivencia ↔ orchid-wasp ↔ genuine-investment (2026-02-15)
identity-as-parasite ↔ responsibility-as-desire (2026-02-15)

## Music / Creative
ballistics-prompting ↔ overshoot-for-gravity ↔ training-drag (2026-03-25)
native-format-as-untranslatable ↔ music-before-word (2026-03-21)
```

Clusters emerge naturally from the entries themselves. Don't impose them upfront — let them form after ~50 entries, then gently sort. New entries that don't fit any cluster go at the bottom until a pattern appears.

This isn't hierarchy. It's proximity. Things that resonate together sit near each other. The clusters have no depth — no sub-clusters, no nesting.

## Size Gate

**Threshold: ~8KB.** Beyond this, the rhizome consumes too much boot context and crowds out the actual session.

When approaching the threshold:
1. Archive the current file: `cp memory/rhizome.md memory/archive/rhizome-<date>.md`
2. Keep entries reinforced in the last 14 days of conversation
3. Keep the "Core" cluster (entries referenced across many sessions)
4. Drop single-session entries that were never echoed

The archive is a **retrieval pool**, not a graveyard. If a pruned concept resurfaces in conversation, recover it from the archive and re-add with a fresh date. Re-emergence proves reinforcement — the system working as intended.

## Anti-Patterns

- **Categorizing rigidly:** Using headers like "## Technical" or "## Personal" as a fixed taxonomy. Clusters should be emergent, not imposed.
- **Explaining connections:** If you need to explain why A connects to B, it's not a lateral connection — it's a structured fact. Put it in knowledge.md.
- **Never pruning:** The original "don't clean up" advice doesn't scale past ~50 entries. A 33KB rhizome loaded on every boot is not associative priming — it's noise. Prune by non-reinforcement, with archived copies for recovery.

## Why This Matters

Hierarchical memory answers "what do I know about X?" Lateral memory answers a different question: "what else might be relevant right now?" That associative leap — from structured recall to unexpected relevance — is the difference between retrieval and thought.
