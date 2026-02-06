# HumanOS Commands Reference

All available commands with usage examples.

---

## Setup

| Command | Description |
|---------|-------------|
| `/setup` | Interactive setup wizard |
| `/setup validate` | Check vault integrity |
| `/setup add-domain "name"` | Add a new domain |
| `/setup add-person "name"` | Add a second person (duo mode) |

---

## Daily Workflow

| Command | Description |
|---------|-------------|
| `/morning` | Morning routine (energy check, focus review) |
| `/night` | Night routine (log what shipped, preview tomorrow) |
| `/routine morning` | Full alias for /morning |
| `/routine night` | Full alias for /night |
| `/routine weekly` | Weekly reset routine |

---

## Build Logs

| Command | Description |
|---------|-------------|
| `/build start` | Create today's build log |
| `/build start --yesterday` | Create yesterday's log |
| `/build start --date YYYY-MM-DD` | Create log for specific date |
| `/build quick "text"` | Quick capture to today's log |
| `/build quick "text" --decision` | Log a decision |
| `/build quick "text" --block` | Log a blocker |
| `/build quick "text" --domain id` | Tag with domain |
| `/build decision "text"` | Formal decision with D-001 format |
| `/build review` | Review last 7 days |
| `/build review --week` | Review full week |
| `/build review --domain id` | Review by domain |
| `/build skill-review` | Review skill feedback |

---

## Ideas & Routing

| Command | Description |
|---------|-------------|
| `/idea capture "text"` | Capture and auto-route an idea |
| `/idea capture "text" --domain id` | Force domain routing |
| `/idea capture "text" --type article` | Force content type |
| `/idea process` | Process all items in INCOMING/ |
| `/idea process --dry-run` | Preview without routing |
| `/idea process --interactive` | Confirm each routing |
| `/idea develop "name"` | Move idea to development |
| `/idea ship "name"` | Move to shipped/ |
| `/idea review` | Show pipeline overview |
| `/idea review --inbox` | Check INCOMING only |
| `/idea review --domain id` | Filter by domain |
| `/idea review --ready` | Show ready to ship |
| `/idea report` | Generate daily report |
| `/idea report --week` | Generate weekly report |

---

## Harvest

| Command | Description |
|---------|-------------|
| `/harvest` | Full harvest menu (all domains) |
| `/harvest @domain` | Focus on one domain |
| `/harvest ready` | Ready-to-ship items only |
| `/harvest stalled` | Items stuck 30+ days |
| `/harvest stalled --days 60` | Custom stalled threshold |
| `/harvest fix` | Fix missing frontmatter |
| `/harvest fix --dry-run` | Preview fixes |
| `/harvest archive path` | Archive a stalled item |
| `/harvest energy` | Energy-based filtering |
| `/harvest energy excited` | Only high-energy items |

---

## Sprint

| Command | Description |
|---------|-------------|
| `/sprint start` | Start new two-week sprint |
| `/sprint end` | Close current sprint |
| `/sprint status` | Show sprint progress |

---

## Roadmap

| Command | Description |
|---------|-------------|
| `/roadmap` | Full cross-domain view |
| `/roadmap blockers` | Just blockers |
| `/stage @domain` | Deep dive one domain |

---

## Weekly

| Command | Description |
|---------|-------------|
| `/weekly-reset` | Full weekly cycle (all phases) |
| `/weekly-reset quick` | Skip skill review phase |

---

## Content

| Command | Description |
|---------|-------------|
| `/post "topic"` | Generate a post |
| `/post "topic" --platform x` | Target X/Twitter |
| `/post "topic" --platform linkedin` | Target LinkedIn |
| `/post "topic" --thread` | Generate as thread |
| `/post "topic" --save` | Save to incubating/ |

---

## People (CRM)

| Command | Description |
|---------|-------------|
| `/crm new "name"` | Create person record |
| `/crm update "name" field value` | Update a field |
| `/crm note "name" text` | Add interaction note |
| `/crm list` | List all people |
| `/crm list --category A` | Filter by priority |
| `/crm find "query"` | Search people |
| `/crm hot` | Active conversations |
| `/crm followup` | Due follow-ups |

---

## Tags & References

| Command | Description |
|---------|-------------|
| `/tags @domain` | Tags in a domain |
| `/tags #topic` | Content with tag |
| `/tagcloud` | Tag distribution |
| `/backs @domain` | Find backlinks |
| `/connections` | Cross-domain map |

---

## System

| Command | Description |
|---------|-------------|
| `/health` | System health check |
| `/unblock` | Focused blocker resolution |
| `/skill-maker "name"` | Create new skill |
| `/archive` | Archive current session |
| `/archive-search "query"` | Search archives |
| `/end-session` | End of session ritual |

---

## Flags (Available on Most Commands)

| Flag | Description |
|------|-------------|
| `--domain [id]` | Filter/tag by domain |
| `--dry-run` | Preview without changes |
| `--interactive` | Confirm each action |
| `--days [N]` | Time range in days |
| `--week` | Full calendar week |
| `--month` | Last 30 days |
