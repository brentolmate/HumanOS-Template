---
name: archive-query
description: Search conversation archives using keyword, domain, tag, and date-based queries.
invocation: user
allowed-tools: Read, Glob, Grep
---

# Archive Query Skill

## Purpose
Search archived conversations for past context, decisions, and outputs.

---

## Commands

### /archive-search "[query]"
Search archives by keyword.

**Usage:**
```
/archive-search "sprint planning"
/archive-search "domain setup" --domain @example-project
/archive-search "decisions" --date 2026-01
```

**Flags:**
- `--domain [@domain]` — Filter by domain
- `--date [YYYY-MM]` — Filter by date range
- `--tag [tag]` — Filter by tag
- `--limit [N]` — Max results (default: 10)

**What it does:**
1. Search archive files for matching content
2. Return summaries with links to full archives
3. Highlight matching sections
