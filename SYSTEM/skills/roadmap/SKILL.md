---
name: roadmap
description: Cross-domain progress and dependencies view. Reads domain list from CONFIG.md.
invocation: user
allowed-tools: Read, Glob
---

# Roadmap Skill — Config-Aware Cross-Domain View

## Purpose
Show cross-domain progress, dependencies, and blockers at a glance.

**Config-aware:** Reads domain list and stages from `SYSTEM/CONFIG.md`.

---

## Config Reading Pattern

1. Read `SYSTEM/CONFIG.md`
2. Parse `domains:` for folder, label, stage, status
3. Build domain status table dynamically
4. Scan `{domain.folder}/BUILD.md` for blockers

---

## Commands

### /roadmap — Full roadmap view

**What it does:**
1. Read CONFIG.md for domain list with stages/status
2. Read `SYSTEM/ROADMAP/Sprint.md` for current focus
3. Scan all `{domain.folder}/BUILD.md` files for blockers
4. Present summary

**Output format:**
```markdown
# Roadmap

## Domain Status
| Domain | Stage | Status | Focus | Blocker |
|--------|-------|--------|-------|---------|
| [from CONFIG.md domains, dynamically] |

## Critical Path
[Sequence based on domain dependencies]

## Blockers Needing Resolution
- @domain: [blocker] — [suggested action]

## This Sprint
Flagship: [from Sprint.md]

---
Last updated: [date]
```

### /roadmap blockers — Just blockers
### /roadmap @domain — Deep dive (use /stage instead)
