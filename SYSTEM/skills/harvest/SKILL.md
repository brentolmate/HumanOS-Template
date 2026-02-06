---
name: harvest
description: Scan incubating folders and generate ready-to-ship menu. Shows what's ready, almost ready, and stalled across all configured domains.
invocation: user
allowed-tools: Read, Write, Glob, Grep, Bash
---

# Harvest Skill — Config-Aware Incubating Content Menu

## Purpose
Scan all `incubating/` folders across configured domains and generate a "Menu" showing what's ready to ship, almost ready, and stalled.

**Config-aware:** Reads domain list from `SYSTEM/CONFIG.md`.

---

## Core Philosophy

**The problem:**
- Files across multiple domains become graveyards
- High cognitive load browsing many files to decide what to work on
- No visibility into what's actually ready vs. abandoned

**The solution:**
- Single command shows harvest menu
- Readiness scoring surfaces what's closest to done
- Stalled detection highlights abandoned work
- Domain focus for deep dives

---

## Config Reading Pattern

**Before scanning:**
1. Read `SYSTEM/CONFIG.md`
2. Parse `domains:` list
3. For each domain, scan `{domain.folder}/incubating/` path
4. Include nested folders: `{domain.folder}/*/incubating/` if they exist

**Dynamic paths (per domain from CONFIG.md):**
- Main: `{domain.folder}/incubating/**/*.md`
- Nested: `{domain.folder}/*/incubating/**/*.md`

---

## Commands

### /harvest — Daily Menu

Generate the full harvest menu.

**Usage:**
```
/harvest
/harvest --days 60    # Custom stalled threshold (default: 30)
```

**What it does:**
1. Read CONFIG.md for domain list
2. For each domain, scan incubating/ folders for .md files
3. Read frontmatter from each file
4. Calculate readiness score
5. Sort into categories: Ready / Almost Ready / Stalled
6. Show by-domain breakdown

**Output format:**
```markdown
HARVEST MENU — YYYY-MM-DD

READY TO SHIP (X)
- @domain: File Name [type] — status: review
- ...

ALMOST READY (X)
- @domain: File Name [type] — needs: [what's missing]
- ...

STALLED (30+ days) (X)
- @domain: filename.md — N days, [issue]
- ...

BY DOMAIN
- @domain-1: X files (Y ready, Z almost, W early)
- @domain-2: X files (Y ready, Z almost, W early)
- ...

SPRINT SUGGESTIONS
Ready items that could ship this sprint:
- Item 1 — type, status
- Item 2 — type, status

ENERGY-MATCHED (excited items)
High-energy items when you have momentum:
- @domain: Item — excited, status

AVOIDANCE ALERT (dread > 30 days)
Items with resistance that may need review:
- @domain: Item — dread, N days
  Consider: Break into smaller pieces? Delegate? Archive?

Quick actions:
  /harvest @domain    — Focus on one domain
  /harvest ready      — Just ready-to-ship
  /harvest stalled    — Review stalled items
  /harvest fix        — Add missing frontmatter
  /harvest energy     — Filter by energy level
```

---

### /harvest [domain] — Domain Focus

Deep dive into a single domain's incubating content.

**Usage:**
```
/harvest @example-project
```

---

### /harvest ready — Ready to Ship Only

Show only files with readiness score > 0.8.

---

### /harvest stalled — Review Stalled Items

Show files untouched for 30+ days.

**Usage:**
```
/harvest stalled
/harvest stalled --days 60
```

---

### /harvest fix — Metadata Repair

Find and fix files with missing or incomplete frontmatter.

**Usage:**
```
/harvest fix
/harvest fix @example-project
/harvest fix --dry-run
```

---

### /harvest archive [path] — Archive Stalled Item

Move a stalled file to the domain's archived/ folder.

---

### /harvest energy — Energy-Based Filtering

Filter content by emotional energy level for ADHD-optimized task selection.

**Usage:**
```
/harvest energy              # Show energy distribution
/harvest energy excited      # Only excited items
/harvest energy dread        # Show dread items for review
```

---

## Readiness Scoring Algorithm

```
readiness = (
  status_score * 0.4 +
  completeness_score * 0.3 +
  content_score * 0.2 +
  recency_score * 0.1
)

where:
  status_score = {seed: 0.1, draft: 0.3, incubating: 0.6, review: 0.85, final: 1.0}
  completeness_score = (fields_present / required_fields)
  content_score = min(word_count / 500, 1.0)
  recency_score = max(0, 1 - (days_since_modified / 90))
```

### Energy-Adjusted Scoring (ADHD-Optimized)

```
sprint_priority = readiness * energy_modifier

where:
  energy_modifier = {excited: 1.2, neutral: 1.0, dread: 0.7}
```

### Readiness Categories

| Score | Category | Meaning |
|-------|----------|---------|
| 0.8+ | Ready to Ship | Can ship with minimal work |
| 0.5-0.79 | Almost Ready | Needs 1-2 things fixed |
| 0.2-0.49 | In Progress | Active development |
| < 0.2 | Early/Seed | Just started |

---

## File Discovery Pattern

```bash
# All incubating folders — dynamically from CONFIG.md
{domain.folder}/incubating/**/*.md
{domain.folder}/*/incubating/**/*.md
```

### Excluded Files
- `.gitkeep` — Placeholder files
- Files in `archived/` subfolders

---

## Frontmatter Schema Reference

See `SYSTEM/Context/harvest-schema.md` for the full standardized schema.

---

## Error Handling

**No incubating folder found:** Skip domain, note in output
**File read error:** Log error, continue scanning
**Malformed frontmatter:** Flag for `/harvest fix`
**Empty domain:** Show "No incubating content"
