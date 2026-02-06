---
name: routine
description: Daily workflow router hub. Routes between morning, night, and weekly routines. Reads people and domains from CONFIG.md. Integrates Sprint.md, build logs, and domain dashboards.
invocation: user
allowed-tools: Read
---

# Routine Router Skill — Config-Aware Daily Workflow Hub

## Purpose
Router hub for daily workflows. One entry point for all daily/weekly routines.

**Config-aware:** Reads people and domains from `SYSTEM/CONFIG.md`.

---

## Config Reading Pattern

**Before any routine:**
1. Read `SYSTEM/CONFIG.md`
2. Parse `people:` list — determines person selection
3. Parse `domains:` list — for dashboard references
4. Solo mode (1 person): Skip person selection, go straight to routine
5. Duo mode (2 people): Ask which person's routine

**Dynamic paths:**
- Person dashboard: `{person.name}-INDEX.md` (root level, if exists)
- Domain dashboards: `{domain.folder}-INDEX.md`
- Sprint: `SYSTEM/ROADMAP/Sprint.md`
- Build logs: `SYSTEM/Logs/Build/YYYY-MM/YYYY-MM-DD.md`

---

## Context Discipline

**Stay under 50% context window for accuracy.**
- Query front matter before reading full files
- Use `/handoff` before hitting context limits
- Prefer short file reads over full document loads

---

## Commands

### /routine morning (alias: /morning)

Start the day with focus review, energy check, and goal setting.

**Usage:**
```
/routine morning
```

**What it does:**
1. **Person check** (duo mode only): Ask which person's routine
2. **Read domain dashboards:** Show active NOW items from INDEX files
3. **Energy check:** Ask "What's your energy level? High / Medium / Low"
4. **Review yesterday -> today:** Quick scan of what carries over
5. **Ask:** "Does today's focus match your energy? Adjust or proceed?"
6. **Show time-based guidance** from Sprint.md daily breakdown
7. **Create/update build log**

---

### /routine night (alias: /night)

End the day: capture what shipped, complete build log, preview tomorrow.

**Usage:**
```
/routine night
```

**What it does:**
1. **Person check** (duo mode only)
2. **Show progress:** Quick scan of what was planned vs done
3. **Ask:** "What shipped today?"
4. **Complete build log**
5. **End of Session questions:**
   - "What did I learn that we should capture?"
   - "Which context file should this go in?"
   - "How did the skills perform?"
6. **Preview tomorrow:** "What's carrying over? What should be priority?"

---

### /routine weekly (alias: /weekly)

Weekly Reset: scan build logs, update dashboards, plan next sprint.

**Usage:**
```
/routine weekly
```

**What it does:**
1. Scan all build logs from the week
2. Update domain INDEX files (clear completed NOW, promote NEXT -> NOW)
3. Plan next week's focus
4. Run skill review if feedback exists

---

## Proactive Suggestions

Context-aware suggestions during routines (offered, not demanded):

**Morning:**
- Sprint awareness (early vs late in sprint)
- Energy-based suggestions (low energy = reduce scope)
- Overdue item warnings

**Night:**
- Completion suggestions
- Tomorrow preview
- Pattern recognition (same item blocked 3+ days)

**Weekly:**
- Sprint health check
- INCOMING queue size
- Inactive domain detection

---

## Error Handling

**Sprint.md missing:** Warn, continue with energy check and goals
**Yesterday's build log missing:** Note it, continue
**Domain dashboard missing:** Skip, continue with other routines
