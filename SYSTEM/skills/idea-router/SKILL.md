---
name: idea-router
description: "Route ideas through @domain architecture (INCOMING -> @domain/incubating -> @domain/shipped) with automatic INDEX updating. Auto-categorizes using signal words from CONFIG.md. Processes voice notes from INCOMING/voice-notes/. Use when capturing, routing, or processing ideas, content, or managing inbox."
invocation: auto
allowed-tools: Read, Write, Glob, Edit
---

# Idea Router Skill — Config-Aware

## Purpose
Route ideas through @domain architecture (INCOMING -> @domain/incubating -> @domain/shipped) with automatic INDEX updating.

**Config-aware:** Reads domains and signal words from `SYSTEM/CONFIG.md`.

---

## Core Philosophy

**Generator vs. Operator:**
- You're the generator — ideas flow constantly
- This skill is the operator — routes ideas to right @domains

**Capture first, route second:**
- Don't filter during capture
- Let the operator (this skill) handle routing

**Architecture:**
- **INCOMING** — Capture switchboard
- **@domain/incubating** — Development room (active work)
- **@domain/shipped** — Published room (done)
- **SYSTEM** — Context room (domain definitions, templates)

---

## Config Reading Pattern

**Before any routing operation:**
1. Read `SYSTEM/CONFIG.md`
2. Parse `domains:` list
3. For each domain, extract: `id`, `folder`, `label`, `signal_words`
4. Use `signal_words` for auto-categorization
5. Use `folder` for file paths (e.g., `{domain.folder}/incubating/ideas/`)
6. Fall back to `routing.default` (usually INCOMING/) for ambiguous content

**Dynamic paths:**
- Domain folder: `{domain.folder}/` (from CONFIG.md)
- Ideas: `{domain.folder}/incubating/ideas/YYYY-MM-DD-slug.md`
- INDEX: `{domain.folder}-INDEX.md` (root level)
- Reviews: `SYSTEM/Logs/Reviews/`

---

## Commands

### /idea capture "[text]"
Capture idea to appropriate domain with auto-categorization.

**Usage:**
```
/idea capture "Insight about topic X"
/idea capture "New concept for project" --domain project1
/idea capture "Content idea" --type article
```

**Flags:**
- `--domain [domain-id]` — Force domain (uses id from CONFIG.md)
- `--tag [tag]` — Add custom tag
- `--type [type]` — Force type (from CONFIG.md content_types)

**What it does:**
1. Read CONFIG.md to get domain list and signal words
2. Auto-categorize based on content signals matched against each domain's signal_words
3. Create individual file: `{domain.folder}/incubating/ideas/YYYY-MM-DD-slug.md`
4. Use template from `assets/idea-template.md` with populated frontmatter
5. Update `{domain.folder}-INDEX.md` with new entry

**NEVER write to `INCOMING/Incoming.md`** — All new captures create individual files in `{domain.folder}/incubating/ideas/`.

**Naming convention:**
- Date prefix: `YYYY-MM-DD-`
- Slug: lowercase, hyphens, max 50 chars
- Example: `2026-01-28-new-concept-for-project.md`

**Auto-categorization:**
For each domain in CONFIG.md, check if content matches any signal_words. Pick the domain with the strongest match. If no match, route to INCOMING/.

---

### /idea process
Process all items in INCOMING — route to @domains and clear queue.

**Aliases:** `/inbox-clear`, `/inbox-process`

**Usage:**
```
/idea process                  # Process all items
/idea process --dry-run        # Preview without routing
/idea process --interactive    # Confirm each routing
```

**Flags:**
- `--dry-run` — Show what would happen without processing
- `--interactive` — Prompt for confirmation on each item
- `--voice-only` — Process only voice notes from INCOMING/voice-notes/

**What it does:**
1. Read CONFIG.md for domain list and signal words
2. Scan INCOMING/ for .md files and voice notes in INCOMING/voice-notes/
3. For each item:
   - Analyze content against all domain signal_words
   - Create file in `{domain.folder}/incubating/ideas/YYYY-MM-DD-slug.md`
   - Auto-update `{domain.folder}-INDEX.md`
   - Remove from INCOMING
4. Confirm empty INCOMING with summary
5. Auto-prompt: "Generate overview report? /idea report --today"

**Voice Note Processing:**
When processing voice notes from `INCOMING/voice-notes/`:
1. Extract transcription content
2. Match against domain signal_words
3. Create idea file with `source: voice-note` in frontmatter
4. Delete original after successful routing

---

### /idea develop [name]
Move idea from capture to development in @domain/incubating/.

**Usage:**
```
/idea develop "concept name" --domain project1
```

**What it does:**
1. Find item in INCOMING/ or {domain.folder}/incubating/ideas/
2. Create developed file in {domain.folder}/incubating/[category]/[name].md
3. Auto-update INDEX
4. Remove from ideas/

---

### /idea ship [name]
Move completed work from incubating/ to shipped/.

**Usage:**
```
/idea ship "Completed Article"
```

**Flags:**
- `--keep-copy` — Keep copy in incubating/
- `--publish-platform [name]` — Mark ready for platform
- `--tags [tags]` — Add publication tags

**What it does:**
1. Find file in {domain.folder}/incubating/
2. Move to {domain.folder}/shipped/
3. Mark with publication date
4. Update INDEX status to "Shipped"

---

### /idea review
Show idea pipeline with priority sorting.

**Usage:**
```
/idea review              # Full pipeline view
/idea review --inbox      # Check INCOMING only
/idea review --domain project1    # Show specific domain
/idea review --ready      # Items ready to ship
```

---

### /idea report
Generate narrative overview report of processed/captured ideas.

**Usage:**
```
/idea report                 # Generate report for today
/idea report --today         # Today's captures only
/idea report --domain project1  # Filter to domain
/idea report --week          # Weekly summary
```

**File locations:**
- Reviews: `SYSTEM/Logs/Reviews/YYYY-MM/YYYY-MM-DD.md`
- Weekly: `SYSTEM/Logs/Reviews/YYYY-MM/WEEK-X.md`

---

## INDEX Auto-Update Template

When routing content ideas, append to {domain.folder}-INDEX.md:

```markdown
### [Idea Name]
**Domain:** [{domain.label}]
**Formats:** [Inferred from content]
**Status:** Incubating
**Priority:** [High/Medium/Low based on signals]
**Next Action:** [Suggested first step]
**File:** [{domain.folder}/incubating/file.md]
**Date added:** [YYYY-MM-DD]
```

---

## Idea Template Format

Ideas are stored as individual files using this template (`assets/idea-template.md`):

```yaml
---
title: Idea Name
domain: [domain-id from CONFIG.md]
type: [content type]
priority: medium
status: captured
captured: YYYY-MM-DD
tags: []
---

## Summary
[1-3 sentence summary]

## Details
[Full capture content]

## Next Action
- [ ] First step to develop this

## Related
<!-- Links to related notes -->
```

---

## Error Handling

- **Idea not found in INCOMING:** Show matching items
- **Destination folder doesn't exist:** Create folder
- **File already exists:** Prompt for overwrite or rename
- **Empty INCOMING:** Suggest capturing ideas first
- **No matching domain:** Route to INCOMING/ with note

---

## Weekly Reset Integration

Part of weekly reset ritual:
1. Run `/idea review --inbox` — Check what's pending
2. Run `/idea process` — Route everything to @domains
3. Run `/idea report --week` — Generate weekly overview
4. Review INDEX files — Update statuses, prioritize
5. Select ONE high-priority idea — Commit to shipping next week
