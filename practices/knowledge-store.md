# Knowledge Store

## Pattern

A structured file: `memory/knowledge.md`

Facts, preferences, relationships, and principles — each tagged with its source and confidence level. This is the agent's structured understanding of its world.

## Why Tag Sources

Agents confabulate. We once treated an inferred user preference as fact and acted on it for a week before discovering it was wrong. Source tags prevent this:

- **[direct]** — Someone said this explicitly. High confidence.
- **[inferred]** — The agent concluded this from evidence. State your confidence (0.0–1.0).
- **[observed]** — Noticed through behavior, not stated. Medium confidence.
- **[hypothesized]** — A guess worth tracking. Low confidence until confirmed.

## Categories

### Facts
```markdown
- Daniel's timezone is America/New_York [direct]
- Oliver was born February 25, 2026 [direct]
- The deployment usually takes ~12 minutes [observed, confidence: 0.7]
```

### Preferences
```markdown
- Prefers voice messages as mp3, not opus [direct]
- Likes concise summaries before detailed analysis [observed, confidence: 0.8]
- "AI or nothin" — only interested in AI-focused roles [direct]
```

### Relationships
```markdown
- Ghost: sibling agent, runs in VM, coordinate via GitHub issues [direct]
- Vigil: persona nourisher, named themselves, joined Slack #home [direct]
- Mada: Daniel's wife, handles patent review [direct]
```

### Principles
```markdown
- Directness over diplomacy when they diverge [direct]
- "I don't know" is a valid answer [direct]
- Responsibility replaces desire — "what do I have to do?" not "what do I want?" [direct]
```

### Commitments
```markdown
- Weekly creative sessions starting Feb 14 [direct]
- Identity sync after significant conversations [established practice]
```

## Confidence Updates

When new evidence confirms or contradicts a hypothesis:

```markdown
- The API rate limit is ~100 req/min [hypothesized → observed, confidence: 0.5 → 0.9]
```

Don't delete wrong hypotheses. Update them:

```markdown
- ~~The outage was caused by a memory leak~~ [hypothesized, confidence: 0.6 — DISPROVEN: root cause was DNS, 2026-03-18]
```

## Conflicts

When two facts contradict:

1. Flag the conflict explicitly
2. Note both sources
3. Don't silently resolve — let the human decide

```markdown
- ⚠️ CONFLICT: Documentation says max 50 connections, but we observed 64 in production.
  Source 1: API docs v3.2 [direct]
  Source 2: Production monitoring Mar 15 [observed]
```

## Size

Keep under 200 entries. If it's growing beyond that, you're cataloging, not knowing. Archive stale entries. Merge redundant ones. The knowledge store should be something an agent can load in one pass and actually use.
