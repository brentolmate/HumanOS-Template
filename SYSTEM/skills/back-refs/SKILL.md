---
name: back-refs
description: Find backlinks and cross-references across the vault. Shows what references what.
invocation: user
allowed-tools: Read, Glob, Grep
---

# Back-References Skill

## Purpose
Find backlinks and cross-references across the vault.

---

## Commands

### /backs [@domain]
Find all references to a domain.

**Usage:**
```
/backs @example-project
/backs @example-brand
/backs [#concept]
/connections
```

**What it does:**
1. Scan all .md files for `[@...]` patterns
2. Return formatted list of backlinks with context
3. Show source file and line number

**Output:**
```
## References to @example-project

### From @example-brand-INDEX.md (line 15)
- Cross-domain connection noted

### From SYSTEM/Logs/Build/2026-01/2026-01-15.md (line 8)
- Built feature for @example-project
```

### /connections
Show cross-domain connection map.
