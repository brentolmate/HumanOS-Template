---
name: crm
description: People CRM — create and manage person records. Config-aware for domain mapping.
invocation: user
allowed-tools: Read, Write, Edit, Glob, Grep
---

# CRM Skill — Config-Aware People Database

## Purpose
Create and manage person records in the People CRM system.

**Config-aware:** Domain mapping reads from `SYSTEM/CONFIG.md`.

---

## Config Reading Pattern

1. Read CONFIG.md `domains:` for domain mapping in person records
2. Use `{domain.folder}` and `{domain.label}` for domain references
3. People list from CONFIG.md used for owner assignment

---

## File Locations

- **People Index:** `SYSTEM/People/People Index.md`
- **Person Template:** `SYSTEM/People/PERSON-TEMPLATE.md`
- **Person Files:** `SYSTEM/People/[Name].md`

---

## Commands

### /crm new "[name]"
Create a new person file from template.

**Parameters (optional):**
- `--status [Conversation|Warm|Aware|Cold]`
- `--category [A|B|C]`
- `--domain [@domain]` — domain from CONFIG.md
- `--company [name]`
- `--email [address]`
- `--tags [tag1,tag2]`
- `--source [how you met]`

### /crm update "[name]" [field] [value]
Update a field in a person's file.

### /crm note "[name]" [note content]
Add a quick interaction note.

### /crm list
Show all people with optional filtering.

### /crm find "[query]"
Search people by name, company, or tags.

### /crm hot
Show people with active conversations.

### /crm followup
Show people needing follow-up.

### /crm-energy "[name]" [level]
Track relationship energy (High/Neutral/Draining).

### /crm-pattern
Analyze outreach patterns.

---

## Person File Structure

```yaml
---
name: Full Name
status: Conversation|Warm|Aware|Cold
category: A|B|C
domain: @domain-from-config
source: How you met
added: YYYY-MM-DD
last_contact: YYYY-MM-DD
follow_up_date: YYYY-MM-DD
company: Company
title: Job Title
tags: [tags]
---

# Full Name

## Contact
## Status
## Domain
## Context
## Relationship History
## Notes
## Next Steps
```

---

## Domain Mapping

Reads from CONFIG.md. Each domain can have associated contacts.

---

## Workflow

1. New contact: `/crm new` with details
2. Initial outreach: Log in Relationship History
3. Status change: `/crm update`
4. Follow-ups: Check `/crm followup` daily
5. Review: Update People Index weekly
