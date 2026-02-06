---
type: system
category: context
status: active
updated: 2026-01-01
tags: []
---

# Tags Reference

Standardized tags used across the vault. Add your own as needed.

---

## Tag Categories

### Status Tags
- `seed` — Raw idea
- `draft` — In development
- `incubating` — Active work
- `review` — Ready for polish
- `final` — Ready to ship
- `shipped` — Published

### Priority Tags
- `now` — This week
- `next` — Next 2 weeks
- `later` — Backlog

### Content Type Tags
- `article`, `essay`, `framework`, `guide`, `research`, `tool`, `course`

### Custom Tags
Add domain-specific tags here as your vault grows.

---

## Usage

Tags appear in YAML frontmatter:
```yaml
Tags: [tag1, tag2, tag3]
```

Query tags with:
```
/tags [#topic]
/tags [domain]
/tagcloud
```
