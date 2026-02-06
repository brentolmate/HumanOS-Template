---
name: system-health
description: System health check — verify symlinks, skill paths, front matter compliance, inbox size, and config validity. Weekly diagnostic.
invocation: user
allowed-tools: Read, Glob, Grep, Bash
---

# System Health Skill

## Purpose
Single command that checks vault integrity and surfaces maintenance debt.

---

## Checks (in order)

### 1. Config Validation
Verify `SYSTEM/CONFIG.md` exists and has required sections.

**Pass:** CONFIG.md has system, people, domains sections
**Fail:** Missing config — run `/setup`

### 2. Symlink Integrity
Verify `.claude/` symlinks resolve to `SYSTEM/` targets.

```bash
ls -la .claude/skills/ 2>/dev/null || echo "BROKEN: .claude/skills symlink"
ls -la .claude/agents/ 2>/dev/null || echo "BROKEN: .claude/agents symlink"
ls -la .claude/commands/ 2>/dev/null || echo "BROKEN: .claude/commands symlink"
```

**Pass:** All symlinks resolve
**Fail:** Run `bash SYSTEM/setup-claude-links.sh`

### 3. Domain Folder Validation
For each domain in CONFIG.md, verify folder exists with BUILD.md.

**Pass:** All domains have folders and BUILD.md
**Fail:** List missing folders — run `/setup add-domain`

### 4. Skill Path Validation
For each skill in `SYSTEM/skills/*/SKILL.md`, verify referenced files exist.

### 5. Front Matter Compliance
Count files with and without YAML front matter across @domain/ folders.

```
Total markdown files: X
With front matter: Y (Z%)
Without: W
```

**Pass:** >80% compliance
**Warn:** 50-80% — suggest `/harvest fix`
**Fail:** <50% — run `/harvest fix`

### 6. INCOMING Queue Size
Count items in INCOMING/ folder.

**Pass:** 0-5 items
**Warn:** 6-15 items — suggest `/idea process`
**Fail:** 15+ items — run `/idea process`

### 7. Build Log Currency
Check if today's or yesterday's build log exists.

**Pass:** Recent build log exists
**Warn:** No log in 3+ days — suggest `/build start`

---

## Output Format

```
SYSTEM HEALTH — YYYY-MM-DD

[PASS] Config valid (X domains, Y people)
[PASS] Symlinks intact (skills, agents, commands)
[PASS] Domain folders complete (X/X)
[PASS] Skill paths valid (X/X)
[WARN] Front matter: 75% (suggest /harvest fix)
[PASS] INCOMING: 3 items
[PASS] Build log: current

Score: 6/7 passed, 1 warning
```

---

## Usage

```
/health
/system-health
```
