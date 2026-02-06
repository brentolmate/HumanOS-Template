# HumanOS — Getting Started

Welcome to your personal knowledge and build system.

---

## First Steps

1. **Run `/setup`** — The wizard configures everything
2. **Run `/build start`** — Create your first build log
3. **Capture an idea:** `/idea capture "your first idea"`
4. **Check status:** `/roadmap`

---

## Daily Workflow

### Morning
```
/morning
```
- Review what's active
- Energy check
- Set today's focus

### During Work
```
/build quick "Shipped feature X" --domain project1
/idea capture "New thought about Y"
```

### Evening
```
/night
```
- Log what shipped
- Capture learnings
- Preview tomorrow

---

## Weekly
```
/weekly-reset
```
- Scan build logs
- Process inbox
- Update dashboards
- Plan next week

---

## Key Commands Reference

| I want to... | Command |
|--------------|---------|
| Start my day | `/morning` |
| Log what I shipped | `/build quick "text"` |
| Capture an idea | `/idea capture "text"` |
| See what's ready to ship | `/harvest` |
| Check all domains | `/roadmap` |
| Get unstuck | `/unblock` |
| End my day | `/night` |
| Weekly reset | `/weekly-reset` |
| Create content | `/post "topic"` |
| Add a new domain | `/setup add-domain "name"` |
| Check vault health | `/health` |

---

## Core Concepts

### @Domains
Your project folders. Each has incubating/ (WIP) and shipped/ (done).

### INCOMING/
Drop anything here. `/idea process` sorts it into domains.

### Build Logs
Daily "what built" tracking. Recognition, not shame.

### Sprints
Two-week focused cycles. Solo or duo mode.

### CONFIG.md
Your vault's brain. Edit once, skills read it automatically.

---

## Need Help?

- **Setup issues:** `/setup validate`
- **Vault health:** `/health`
- **Stuck on something:** `/unblock`
- **Full docs:** See SETUP-GUIDE.md and COMMANDS.md
