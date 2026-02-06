# HumanOS Template

A personal knowledge and build system for 2E/ND creators running multi-domain creative and knowledge work.

Built for [Claude Code](https://claude.ai/claude-code). Designed for neurodivergent brains.

## What Is This?

HumanOS is a vault structure + AI skill system that helps you:

- **Capture ideas** and auto-route them to the right project
- **Track what you build** (not what you failed to do)
- **Manage multiple domains** (projects, brands, creative work) from one place
- **Ship work** with energy-aware prioritization
- **Sprint plan** in solo or duo mode

It's opinionated about structure (flat folders, @domain prefixes, incubating/shipped binary) and flexible about content (you decide your domains, your voice, your workflow).

## Who Is This For?

- Creators managing 2-6 projects simultaneously
- Neurodivergent people who need external scaffolding
- Builders who want recognition-based tracking (what built) over task-based shame (what's overdue)
- People using Claude Code as a creative partner

## Quick Start

```bash
# 1. Clone the template
git clone https://github.com/[your-username]/HumanOS-Template.git my-vault
cd my-vault

# 2. Set up symlinks for Claude Code
bash SYSTEM/setup-claude-links.sh

# 3. Open in Claude Code and run the setup wizard
claude
# Then type: /setup
```

The `/setup` wizard walks you through:
1. Your name and working style
2. Your project domains (1-6)
3. Solo or duo mode
4. Config generation and folder creation

## Vault Structure

```
my-vault/
├── .claude/CLAUDE.md          # Claude Code instructions
├── SYSTEM/
│   ├── CONFIG.md              # Your configuration (edit once)
│   ├── profiles/              # Person profiles
│   ├── skills/                # 18 starter skills
│   ├── extras/                # Optional add-on skills
│   ├── Context/               # Shared context files
│   ├── ROADMAP/               # Sprint and build tracking
│   ├── Logs/                  # Build logs, decisions, reviews
│   └── Docs/                  # Documentation
├── @[your-domain-1]/          # Project domain
│   ├── BUILD.md               # Stage checklist
│   ├── incubating/            # Work in progress
│   └── shipped/               # Published work
├── @[your-domain-2]/          # Another domain
├── INCOMING/                  # Capture bucket
└── README.md
```

## Skills (18 Included)

| Skill | Command | What It Does |
|-------|---------|-------------|
| Setup | `/setup` | Configure your vault |
| Build Log | `/build start` | Daily build tracking |
| Idea Router | `/idea capture "text"` | Auto-route ideas to domains |
| Harvest | `/harvest` | See what's ready to ship |
| Sprint | `/sprint start` | Two-week sprint management |
| Roadmap | `/roadmap` | Cross-domain status view |
| Routine | `/morning` / `/night` | Daily workflow routines |
| Weekly Reset | `/weekly-reset` | Full weekly cycle |
| Post Generator | `/post "topic"` | Generate content in your voice |
| System Health | `/health` | Vault integrity check |
| Skill Maker | `/skill-maker "name"` | Create new skills |
| Unblock | `/unblock` | Focused blocker resolution |
| Back Refs | `/backs @domain` | Find cross-references |
| Tag Tracker | `/tags #topic` | Query by tags |
| Archive | `/archive` | Save session to archive |
| Archive Query | `/archive-search "query"` | Search past sessions |
| End of Session | `/end-session` | Capture learnings |
| CRM | `/crm new "name"` | People relationship tracking |

## 2E-Friendly Defaults

These aren't optional features — they're baked into the system:

1. **Capture first, sort second** — INCOMING/ always exists
2. **Flat over nested** — Max 2 levels in any @domain
3. **Visual patterns** — @prefix convention everywhere
4. **Binary states** — incubating/shipped, not complex workflows
5. **Burst-friendly** — All skills support quick capture mode
6. **Low shame** — "What Built" not "Tasks Done"
7. **Recognition over recall** — INDEX with NOW/NEXT/LATER
8. **Energy-aware** — Energy checks in routines, harvest scoring

## Build Stages

Every domain progresses through:

```
0. Concept → 1. Foundation → 2. Core Assets → 3. Soft Launch → 4. Growth → 5. Operating
```

## Solo vs Duo Mode

- **Solo:** Single person, single-column sprints, no handoff templates
- **Duo:** Two people, split columns, handoff templates, task ownership

Configure in `SYSTEM/CONFIG.md` or via `/setup`.

## Extending

- **Add a domain:** `/setup add-domain "new-project"`
- **Add a person:** `/setup add-person "Partner Name"`
- **Add a skill:** `/skill-maker "my-skill"`
- **Add extras:** Copy from `SYSTEM/extras/` to `SYSTEM/skills/`

## Requirements

- [Claude Code](https://claude.ai/claude-code) CLI
- Git
- Optional: [Obsidian](https://obsidian.md) for visual editing

## License

MIT
