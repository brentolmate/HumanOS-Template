---
name: end-of-session
description: End of session ritual. Captures learnings, updates context, logs skill feedback. Run before closing any work session.
invocation: user
allowed-tools: Read, Write, Edit
---

# End of Session — Session Ritual

## Purpose
Automate the end-of-session ritual to capture learnings and maintain context.

**Trigger:** `/end-session` or "end session", "wrap up"

---

## Flow

### 1. Session Rating
- **Green** — Flow state, great progress
- **Yellow** — Functional but friction
- **Red** — Blocked, collapsed, or derailed

### 2. Key Learnings
- "What did you learn about your work today?"
- "Any new patterns discovered?"
- "Breakthroughs to remember?"

### 3. Context Updates
- "Which context file should this go in?"
- Update the appropriate file (profile, Writing Voice, domain context)

### 4. Skill Feedback
- "How did the skills perform?"
- "Any friction with specific skills?"
- Log to `SYSTEM/skills/[name]/feedback/good-examples.md` or `anti-patterns.md`

### 5. Build Log
- Ensure today's build log is complete
- Add session rating and learnings

---

## Output

After ritual completes:
```
Session wrapped.
- Rating: [color]
- Learnings captured: [count]
- Context updated: [file(s)]
- Skill feedback: [count] items logged
- Build log: [complete/needs update]
```
