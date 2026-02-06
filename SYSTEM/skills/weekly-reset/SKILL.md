---
name: weekly-reset
description: "Full weekly cycle in one command. Chains: week summary, idea processing, sprint status, skill review. Config-aware."
invocation: user
allowed-tools: Read, Write, Glob, Grep
---

# Weekly Reset — Config-Aware Chained Skill Execution

**One command for full weekly cycle.** Chains multiple skills together.

**Config-aware:** Reads domains from CONFIG.md for scanning and dashboard updates.

---

## Config Reading Pattern

1. Read CONFIG.md for domain list
2. Phase 2 (idea processing) uses domain signal_words
3. Phase 5 (dashboards) iterates all domain INDEX files

---

## Commands

### /weekly-reset
Run full weekly reset cycle.

### /weekly-reset quick
Run abbreviated version (skip skill review).

---

## Execution Flow

### Phase 1: Week Summary (10 min)
1. Scan build logs from `SYSTEM/Logs/Build/YYYY-MM/` for current week
2. Extract "What Built", "Decisions Made", "What Emerged"
3. Identify blockers resolved vs. persisting

### Phase 2: Idea Processing (5 min)
1. Scan INCOMING/ for unrouted items
2. Auto-categorize using CONFIG.md domain signal_words
3. Route to {domain.folder}/incubating/
4. Update INDEX files

### Phase 3: Sprint Status (5 min)
1. Read Sprint.md
2. Check flagship progress
3. Project forward: on track / at risk / behind

### Phase 4: Skill Review (10 min) — Skip with `quick`
1. Scan `.claude/skills/*/feedback/`
2. Identify skills with new feedback
3. Propose updates

### Phase 5: Dashboard Updates (5 min)
1. For each domain in CONFIG.md:
   - Update `{domain.folder}-INDEX.md`
   - Clear completed NOW, promote NEXT -> NOW
2. Set weekly focus

---

## Final Output

```markdown
# Weekly Reset Complete — YYYY-MM-DD

## Summary
- **Shipped:** N items across M domains
- **Ideas processed:** X routed, Y remaining
- **Sprint status:** [on track/at risk/behind]
- **Skills reviewed:** N with feedback

## Next Week Preview
- **Priority 1:** [focus]
- **Blockers to address:** [list]

## Actions Taken
- [x] Build logs scanned
- [x] Ideas processed and routed
- [x] Sprint status checked
- [x] Skills reviewed (if not quick mode)
- [x] Dashboards updated
```

---

## Error Handling

- Build logs missing: Note which days, continue
- INCOMING empty: Skip Phase 2
- Sprint.md missing: Warn, skip Phase 3
- No skill feedback: Skip Phase 4
