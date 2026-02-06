---
name: build-log
description: Create daily build logs for tracking what shipped across all configured domains. One unified daily log captures what built. Use at start or end of any work session.
invocation: user
allowed-tools: Read, Write, Bash
---

# Build Log Skill — Config-Aware Daily Build Tracking

## Purpose
Create daily build logs for tracking what shipped across your domains. Build logs are Git for cognition, not Jira for tasks — recognition over perfection.

**Config-aware:** Reads domains from `SYSTEM/CONFIG.md` for domain tagging.

---

## Core Philosophy

**Build logs, not task lists:**
- Capture what happened, not what should happen
- Recognition over recall — see patterns by scanning
- Empty sections are fine — no shame

**Burst-friendly:**
- Drop in, log what you have, leave
- One section only = totally valid
- No required fields

**Cross-domain visibility:**
- One daily log = entire ecosystem
- See connections between domains
- Pattern recognition across projects

---

## Config Reading Pattern

**For domain tagging:**
1. Read CONFIG.md `domains:` list
2. Use `{domain.folder}` for [@domain] tags in log entries
3. Build log template uses generic domain operations section

---

## File Locations

- **Template:** `SYSTEM/Logs/Build/BUILD-TEMPLATE.md`
- **Build logs:** `SYSTEM/Logs/Build/YYYY-MM/YYYY-MM-DD.md`
- **Decisions:** `SYSTEM/Logs/Decisions/YYYY-MM.md`
- **Master index:** `SYSTEM/Logs/Decisions/DECISIONS.md`

---

## Commands

### /build start
Create today's build log from template.

**Usage:**
```
/build start
/build start --yesterday
/build start --date 2026-01-15
```

**Flags:**
- `--date [YYYY-MM-DD]` — Create log for specific date
- `--yesterday` — Create log for yesterday
- `--template` — Show template without creating file

**What it does:**
1. Check if log exists for today
2. If not, copy BUILD-TEMPLATE.md to today's date
3. Pre-fill date header
4. Open file for editing

---

### /build quick "[text]"
Quick capture to today's build log.

**Usage:**
```
/build quick "Shipped first article"
/build quick "Decided on platform" --decision
/build quick "Blocked on design" --block
```

**Flags:**
- `--decision` — Add to "Decisions Made"
- `--block` — Add to "What Broke/Blocked"
- `--emerged` — Add to "What Emerged"
- `--domain [domain-id]` — Tag with domain from CONFIG.md

---

### /build decision "[text]"
Capture decision with D-001 format.

**Usage:**
```
/build decision "Use X platform for Y"
/build decision "Pause feature, run tests first" --impact high
```

---

### /build review
Review recent build logs and identify patterns.

**Usage:**
```
/build review              # Last 7 days
/build review --week
/build review --domain project1
```

---

### /build skill-review
Review skill performance from feedback directories.

---

## Build Log Template

```markdown
# Build Log — {{date}}

**Energy:** High | Medium | Low
**Session:** Morning | Midday | Afternoon | Burst

---

## What Built (Ship Log)

*What shipped or moved forward:*

- [@domain] **What shipped**: Brief context

---

## Domain Operations (If applicable)

*Track domain-specific work — customize per your domains:*

- [Notes about domain work today]

---

## Decisions Made

- **D-001 [topic]**: Decision in one line
  - Context: What triggered it
  - Impact: What this changes

---

## What Broke / Blocked

- **Block**: What got stuck
  - Attempted: What you tried
  - Next: What to try next

---

## What Emerged

- **Pattern**: What you noticed

---

## Tomorrow's Build

- [@domain] Focus: ___________________

---

## Session Rating

**Build quality:** Ship-ready | Progress | Stuck
**Regulation check:** What protected or drained your battery today?
```

---

## 2E-Friendly Design

- @domain prefixes = instant visual scan
- Emoji states for energy reading
- Color coding for status at a glance
- Bold headers = skip reading, jump to what matters
- One section only = totally valid
- "What Built" not "Tasks Done" = recognition, not judgment
