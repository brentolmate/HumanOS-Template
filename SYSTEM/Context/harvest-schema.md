---
type: system
category: context
status: active
updated: 2026-01-01
tags: []
---

# Harvest Schema — Standardized Frontmatter

The canonical frontmatter schema for all incubating content across domains.

---

## Required Fields

| Field | Type | Values | Example |
|-------|------|--------|---------|
| `Date` | ISO date | YYYY-MM-DD | `2026-01-29` |
| `Type` | enum | See Content Types below | `Article` |
| `Status` | enum | seed, draft, incubating, review, final | `incubating` |
| `Domain` | string | @domain from CONFIG.md | `@example-project` |

---

## Optional Fields

| Field | Type | Values | Example |
|-------|------|--------|---------|
| `Priority` | enum | High, Medium, Low | `High` |
| `Energy` | enum | excited, neutral, dread | `excited` |
| `Tags` | array | Any tags | `[topic1, topic2]` |
| `Source` | string | Origin of content | `INCOMING/` |

### Energy Field (ADHD-Optimized)

Tag tasks with how you FEEL about doing them. For ADHD/2E, emotional state is the biggest predictor of task completion.

| Value | Emoji | Meaning | Use for |
|-------|-------|---------|---------|
| `excited` | green | High energy, want to do it | Pick when you have momentum |
| `neutral` | yellow | No strong feeling | Default for new items |
| `dread` | red | Avoiding, resistance | Surface for review if stalled 30+ days |

---

## Content Types

Configure available types in `SYSTEM/CONFIG.md` under `content_types:`.

Default types:
- Article, Essay, Framework, Guide, Research, Tool, Course, Music, Visual

Add domain-specific types as needed.

---

## Status Values

| Status | Meaning | Readiness Score |
|--------|---------|-----------------|
| `seed` | Raw idea, minimal content | 0.1 |
| `draft` | Initial development | 0.3 |
| `incubating` | Active work, structure exists | 0.6 |
| `review` | Ready for QC/polish | 0.85 |
| `final` | Ready to ship | 1.0 |

### Status Progression

```
seed -> draft -> incubating -> review -> final -> [shipped/]
```

Files move from `incubating/` to `shipped/` folder when published.

---

## Template Example

```yaml
---
Date: 2026-01-29
Type: Article
Status: incubating
Domain: @example-project
Priority: Medium
Energy: excited
Tags: [topic1, topic2]
---
```

---

## Validation Rules

### Required for All Files
1. Must have `---` YAML delimiters
2. Must have `Date`, `Type`, `Status`, `Domain`
3. Date must be valid ISO format

### Field Name Conventions
- Use Title Case for field names (`Date` not `date`)
- Use lowercase for enum values (`incubating` not `Incubating`)
- Exception: Domain uses `@` prefix (`@example-project`)

---

## Related Files

- **Harvest Skill:** `.claude/skills/harvest/SKILL.md`
- **Tags Reference:** `SYSTEM/Context/Tags.md`
