---
name: archive
description: Archive the current conversation to AI-CHAT-ARCHIVE with proper formatting and indexing.
invocation: user
allowed-tools: Read, Write, Glob, Bash
---

# Archive Skill — Conversation Archival

## Purpose
Save the current conversation to a searchable archive for future reference.

---

## Commands

### /archive
Archive the current session.

**Usage:**
```
/archive
/archive --title "Sprint planning session"
/archive --tags "sprint,planning,domains"
```

**Flags:**
- `--title [text]` — Custom title (default: auto-generated from content)
- `--tags [tag1,tag2]` — Tags for indexing
- `--domain [domain]` — Associate with a domain

**What it does:**
1. Summarize the conversation
2. Extract key decisions and outputs
3. Save to archive with proper frontmatter
4. Index for future search

---

## Archive Format

```yaml
---
title: Session Title
date: YYYY-MM-DD
tags: [tag1, tag2]
domain: @domain
summary: One-line summary
---

# Session: [Title]

## Summary
[Key points from session]

## Decisions Made
[Any decisions]

## Outputs Created
[Files created or modified]

## Key Insights
[Patterns or learnings]
```
