---
name: sprint
description: Two-week sprint management. Archive previous sprint, create new Sprint.md with flagship goal, daily breakdowns, and volume targets. Supports solo and duo mode via CONFIG.md.
invocation: user
allowed-tools: Read, Write, Edit
---

# Sprint Skill — Config-Aware Sprint Management

## Purpose
Automate the two-week sprint kickoff process. Reads people and domains from CONFIG.md to generate appropriate sprint structure.

**Config-aware:** Solo mode (1 person) or duo mode (2 people) from CONFIG.md.

---

## Config Reading Pattern

**Before sprint operations:**
1. Read `SYSTEM/CONFIG.md`
2. Parse `people:` list — determines solo vs duo mode
3. Parse `domains:` list — for domain status table
4. Parse `sprint:` settings — duration, task owners

**Mode detection:**
- 1 person in `people:` → Solo mode (single column, no handoffs)
- 2 people in `people:` → Duo mode (split columns, handoff templates)

---

## File Locations

- **Active Sprint:** `SYSTEM/ROADMAP/Sprint.md`
- **Archive:** `SYSTEM/Archive/Sprint-Archive/Week X-Y.md`
- **Roadmap:** `SYSTEM/ROADMAP/Master-Roadmap.md`

---

## Commands

### /sprint start

Kick off a new two-week sprint.

**Usage:**
```
/sprint start
```

**What it does:**
1. Read CONFIG.md for people and domain list
2. Ask for sprint details: Name, flagship goal, deferrals
3. Archive previous sprint if exists
4. Create new Sprint.md with:
   - YAML frontmatter
   - Flagship goal
   - Daily breakdown tables (solo: single column, duo: person columns)
   - Volume targets
   - Domain status from CONFIG.md
5. Show summary

**Solo Mode Sprint Template:**
```markdown
---
name: Week X-Y
startDate: 'YYYY-MM-DD'
endDate: 'YYYY-MM-DD'
status: active
---

# Sprint: Week X-Y

**Flagship:** [Goal]
**Outcome:** [Expected outcome]

---

## Daily Breakdown

### Monday — Sprint Kickoff
| Block | Focus |
|-------|-------|
| Morning (2hr) | TBD |
| Midday (2hr) | TBD |
| Afternoon (1hr) | TBD |

[... repeat for each day ...]
```

**Duo Mode Sprint Template:**
```markdown
---
name: Week X-Y
startDate: 'YYYY-MM-DD'
endDate: 'YYYY-MM-DD'
status: active
---

# Sprint: Week X-Y ([Person1] + [Person2] Split)

**Flagship:** [Goal]
**Outcome:** [Expected outcome]

---

## Daily Breakdown

### Monday — Sprint Kickoff
| Block | [Person1] | [Person2] |
|-------|-----------|-----------|
| Morning (2hr) | TBD | TBD |
| Midday (2hr) | TBD | TBD |
| Afternoon (1hr) | TBD | TBD |

[... repeat for each day ...]

## Handoff Templates

### [Person2] -> [Person1]
WHO: [Name] — [context]
NEXT STEP:

### [Person1] -> [Person2]
3 WINS/INSIGHTS:
1.
2.
3.
```

---

### /sprint end

Close and archive the current sprint.

**What it does:**
1. Read current Sprint.md
2. Archive to `SYSTEM/Archive/Sprint-Archive/Week X-Y.md`
3. Mark as complete
4. Extract learnings
5. Ask: "Ready to start new sprint?"

---

### /sprint status

Show current sprint progress.

**What it does:**
1. Read Sprint.md
2. Show name, dates, days remaining
3. Show flagship progress
4. Show today's focus from daily breakdown

---

## Task Assignment (Duo Mode Only)

When CONFIG.md has 2 people and `sprint.task_owners` is configured:
- Map task types to people based on config
- Ask for owner when unclear

**Solo mode:** Skip owner field entirely.

---

## Error Handling

**No previous Sprint.md:** Create fresh without archiving
**Archive directory missing:** Create it first
**Solo mode with duo references:** Gracefully ignore second person columns
