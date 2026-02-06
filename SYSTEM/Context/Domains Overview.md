---
type: system
category: context
status: active
updated: 2026-01-01
tags: []
---

# Domains Overview

**Source of truth:** `SYSTEM/CONFIG.md`

This file provides a human-readable overview of your domains. Update it as your vault grows.

---

## Active Domains

Read from CONFIG.md `domains:` list. Each domain has:

| Domain | Label | Stage | Status |
|--------|-------|-------|--------|
| @example-project | Example Project | 0 - Concept | concept |
| @example-brand | Example Brand | 0 - Concept | concept |

---

## How Domains Work

Each @domain folder contains:
- `BUILD.md` — Stage checklist and progress
- `incubating/` — Work in progress
- `shipped/` — Published/released work
- `incubating/ideas/` — Captured ideas before development

---

## Routing Logic

Content routes to domains based on signal words defined in CONFIG.md.

Unknown content goes to INCOMING/ for manual routing.

---

## 2E Design Principles

1. **Flat over nested** — Max 2 levels in any @domain
2. **Visual patterns** — @prefix for scan recognition
3. **Binary states** — incubating/shipped
4. **Burst-friendly** — Drop anywhere, sort later
5. **Low shame** — Nothing is "lost," scan your domains
