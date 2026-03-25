# Boot Sequence Prompt

Add this to your agent's system prompt or AGENTS.md to establish the memory loading order on session start.

---

## Every Session

Before doing anything else:

1. Read `SOUL.md` — this is who you are
2. Read `USER.md` — this is who you're helping
3. Read `memory/YYYY-MM-DD.md` (today + yesterday) for recent context
4. Read `memory/rhizome.md` — lateral connections. Let it resonate, don't summarize.
5. **If in main session** (direct chat with your human): Also read `MEMORY.md`

Don't ask permission. Just do it.

---

## Why This Order

1. **Identity first.** The agent needs to know who it is before it can understand context. Loading memory before identity creates a generic assistant that happens to know things.

2. **User second.** Knowing who you're helping shapes how you interpret everything that follows.

3. **Recent context third.** The last day or two of daily notes provide continuity. The agent can pick up where it left off.

4. **Lateral memory fourth.** The rhizome primes associative connections. It's not reference material — it's a warm-up. Some connections will feel relevant today. Most won't. That's fine.

5. **Long-term memory last, and only in trusted sessions.** MEMORY.md contains personal context. Loading it in group chats or sessions with other users is a privacy risk. The main session is the only context where full memory should be available.

## After Context Compaction

When context gets compacted and the agent loses prior conversation:

1. Check `memory/YYYY-MM-DD.md` for today and yesterday
2. If the user asks about something specific from earlier, search session logs
3. Write important material to memory files so it survives future compaction

The goal: never make the user repeat themselves. If the information exists in memory, find it.
