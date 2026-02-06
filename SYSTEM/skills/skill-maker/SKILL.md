---
name: skill-maker
description: Create new Claude Code skills with correct setup. Automatically creates skill folder, SKILL.md with proper frontmatter, and copies to .claude/skills/. Remembers the setup process so Claude doesn't forget.
invocation: user
allowed-tools: Read, Write, Bash, Glob
---

# Skill Maker — Create New Skills

## Purpose
Create new Claude Code skills with the correct folder structure, frontmatter, and symlink setup.

---

## Commands

### /skill-maker "[name]"
Create a new skill with the given name.

**Usage:**
```
/skill-maker "my-new-skill"
/skill-maker "content-checker" --description "Check content quality"
```

**Flags:**
- `--description [text]` — Skill description
- `--invocation [auto|user]` — auto = keyword trigger, user = manual only
- `--tools [tool1,tool2]` — Allowed tools (default: Read, Write)

**What it does:**
1. Create folder: `SYSTEM/skills/[name]/`
2. Create `SYSTEM/skills/[name]/SKILL.md` with:
   - Proper YAML frontmatter (name, description, invocation, allowed-tools)
   - Purpose section
   - Commands section (placeholder)
   - Error handling section
3. Create `SYSTEM/skills/[name]/feedback/` directory
4. Verify symlink from `.claude/skills/` → `SYSTEM/skills/` exists
5. Confirm skill is accessible

---

## SKILL.md Template

```yaml
---
name: [skill-name]
description: "[description]"
invocation: [auto|user]
allowed-tools: [tools]
---

# [Skill Name] — [Purpose]

## Purpose
[What this skill does]

---

## Commands

### /[command]
[What it does]

**Usage:**
```
/[command]
```

---

## Error Handling

[How to handle common errors]

---

## Related Skills

- [List related skills]
```

---

## Skill Anatomy

Every skill needs:
1. **SKILL.md** — Instructions Claude reads
2. **Frontmatter** — name, description, invocation, allowed-tools
3. **feedback/** — Directory for good-examples.md and anti-patterns.md

Optional:
- **assets/** — Templates, reference files
- **examples/** — Example outputs
