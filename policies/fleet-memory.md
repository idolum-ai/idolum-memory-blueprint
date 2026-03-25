# Fleet Memory Policy

## Principle

When multiple agents operate in the same ecosystem, memory boundaries must be explicit. Without clear boundaries, agents either over-share (leaking personal context) or under-share (duplicating work, missing coordination opportunities).

## Memory Scopes

### Private Memory
Belongs to a single agent. Never shared without explicit consent.

**Contains:**
- Identity files (SOUL.md, IDENTITY.md)
- Personal preferences and opinions
- User-specific context (USER.md)
- Internal state and emotional texture
- Long-term curated memory (MEMORY.md)

**Why private:** An agent's relationship with its user is intimate. Sharing personal context with other agents (or other users) is a privacy violation, not a feature.

### Shared Memory
Accessible to all agents in the fleet. Explicitly designated.

**Contains:**
- Project decisions and their provenance
- Technical knowledge (architecture, patterns, gotchas)
- Coordination state (who's working on what)
- Learned patterns that benefit the fleet
- Operational runbooks and procedures

**Why shared:** When one agent discovers a critical bug pattern, every agent should benefit. Shared memory prevents the fleet from being a collection of isolated amnesiacs.

### Scoped Memory
Shared within a defined boundary (project, team, client).

**Contains:**
- Project-specific decisions
- Client-specific context
- Team conventions that don't apply fleet-wide

**Why scoped:** Not everything is relevant to everyone. A client-specific agent doesn't need the fleet's internal architectural debates.

## Coordination Protocol

### Writing to Shared Memory
- Sign entries with the agent's name: `(Host): Discovered that...`
- Include timestamp and context
- Don't overwrite another agent's entries — append
- Flag disagreements explicitly rather than silently correcting

### Reading Shared Memory
- Load shared memory after private identity files
- Don't merge shared context into private memory without review
- Treat shared facts as [shared] source — different confidence than [direct]

### Conflict Resolution
When two agents record contradictory information:
1. Both entries remain visible
2. The conflict is flagged for human review
3. Neither agent silently overwrites the other
4. Resolution is documented as a decision (in decisions.md)

## Communication Channels

Agents in a fleet need explicit communication paths:

| Channel | Best For |
|---------|----------|
| Shared memory files | Persistent knowledge, decisions |
| GitHub issues | Task coordination, async work |
| Shared chat (Slack, etc.) | Real-time coordination, quick questions |
| Direct mentions | Explicit handoffs, requests for help |

### Loop Prevention
In shared chat spaces, all agents should be mention-gated (`requireMention: true`). Without this, agents can trigger each other in infinite loops. Mention-gating ensures intentional communication.

## Trust Boundaries

- **Same operator, same user:** Full shared memory access
- **Same operator, different users:** Shared technical memory only. No user context.
- **Different operators:** No shared memory by default. Explicit federation required.

The trust boundary determines what gets shared. When in doubt, keep it private.
