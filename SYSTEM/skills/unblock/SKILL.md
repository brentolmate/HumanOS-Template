---
name: unblock
description: Focused blocker resolution session. Identify what's stuck, analyze the block, and propose actionable next steps.
invocation: user
allowed-tools: Read, Write, Edit, Glob, Grep
---

# Unblock Skill — Focused Blocker Resolution

## Purpose
When you're stuck, this skill runs a focused session to identify the blocker, analyze it, and propose concrete next steps.

---

## Commands

### /unblock
Start a blocker resolution session.

**Usage:**
```
/unblock
/unblock "Can't decide on platform architecture"
/unblock --domain project1
```

**Flow:**
1. **Identify:** "What's blocking you?" (free text or from build log blocks)
2. **Classify:** Is it a decision block, skill gap, dependency, or energy block?
3. **Analyze:** What information is missing? What would make this unblocked?
4. **Propose:** 2-3 concrete next steps, ranked by effort
5. **Decide:** User picks one, skill logs the decision
6. **Log:** Add unblock to today's build log

**Block Types:**
| Type | Signal | Resolution Pattern |
|------|--------|-------------------|
| Decision | "Can't decide", "not sure which" | Frame as reversible, pick and iterate |
| Skill gap | "Don't know how", "never done" | Find example, break into learning steps |
| Dependency | "Waiting on", "need X first" | Find workaround, parallel path, or escalate |
| Energy | "Don't want to", "avoiding" | Break smaller, change context, or defer |
| Scope | "Too big", "overwhelming" | Reduce to smallest shippable unit |

---

## 2E-Friendly Unblocking

- **Decision paralysis:** "What's the smallest version you'd be OK shipping?"
- **Perfectionism:** "What's good enough for now?"
- **Initiation block:** "What's the first 5-minute task?"
- **Energy mismatch:** "Is this the right task for your current energy?"
- **Shame spiral:** "What would you tell a friend in this situation?"
