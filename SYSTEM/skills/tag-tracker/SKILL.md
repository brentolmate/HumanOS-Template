---
name: tag-tracker
description: Query content by tags across the vault. Tag distribution, filtering, and cloud views.
invocation: user
allowed-tools: Read, Glob, Grep
---

# Tag Tracker Skill

## Purpose
Query and analyze tags across the vault.

---

## Commands

### /tags [domain]
Show all tags in a domain.

### /tags [#topic]
Find all content with a tag.

### /tags status:shipped
Find all content with a status.

### /tagcloud
Show visual tag distribution across all domains.

**Usage:**
```
/tags @example-project
/tags #topic-name
/tags status:incubating
/tagcloud
```

**What it does:**
1. Scan INDEX files and domain folders for tags in frontmatter
2. Return formatted list of content with matching tags
3. Show tag distribution and frequency

**Reference:** `SYSTEM/Context/Tags.md`
