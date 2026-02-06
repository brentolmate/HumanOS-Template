---
name: monthly-report
description: Generate monthly progress report aggregating build logs, sprint outcomes, and domain status.
invocation: user
allowed-tools: Read, Write, Glob, Grep
---

# Monthly Report — Progress Aggregation

## Purpose
Generate a monthly summary of progress across all domains.

---

## Commands

### /monthly-report
Generate report for current month.

**Usage:**
```
/monthly-report
/monthly-report --month 2026-01
```

**What it does:**
1. Scan all build logs for the month
2. Aggregate "What Built" across domains
3. Summarize decisions made
4. Show domain stage changes
5. Identify patterns and themes
6. Output formatted report to `SYSTEM/Logs/Reviews/YYYY-MM-monthly.md`
