# Decisions Log

## [2026-02-10] Memory Decay as First-Class Concept

**Context:** Agent memory was growing unbounded. Loading all history on boot
was slow and diluted relevance. Needed a way to manage memory lifecycle.

**Options considered:**
- Fixed window (keep last N days) — simple but loses important old memories
- Manual curation only — doesn't scale, agent forgets to prune
- Temperature-based decay with access tracking — nuanced, automatic, respects usage patterns

**Decision:** Temperature-based decay with four bands (hot/warm/cold/frozen).
Access patterns (touch count) keep frequently-referenced memories warm
regardless of age.

**Expected outcome:** Working memory stays small and relevant. Important old
memories survive through access patterns. Unused memories naturally fade.

**Decided by:** Established through practice, formalized in policy.

---

## [2026-02-15] Lateral Memory Over Hierarchical

**Context:** Structured knowledge store (knowledge.md) captures facts well
but misses the connections between ideas that make memory useful. Needed
a way to capture associative links.

**Options considered:**
- Tags on knowledge entries — limited to predefined categories
- Graph database — over-engineered for the scale
- Flat connection list (rhizome) — simple, no hierarchy, forgetting by non-reinforcement

**Decision:** Rhizome pattern. One line per connection chain. No categories,
no headers. Connections that matter get re-added naturally. Others fade.

**Expected outcome:** Serendipitous connections surface during boot sequence.
Memory feels more like thinking, less like retrieval.

**Decided by:** Inspired by Deleuze & Guattari's rhizome concept. Validated through practice.

---
