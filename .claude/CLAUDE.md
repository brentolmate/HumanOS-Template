# HumanOS

Personal knowledge and build system.

## Configuration

**All domain names, people, and routing rules live in `SYSTEM/CONFIG.md`.**
Read CONFIG.md before executing any skill that references domains or people.

## Vault Structure

```
[Vault Root]/
├── @[domain-1]/     # Project domain (from CONFIG.md)
├── @[domain-2]/     # Project domain (from CONFIG.md)
├── ...              # Additional domains
├── INCOMING/        # Capture bucket (sort later)
└── SYSTEM/          # Infrastructure
    ├── CONFIG.md    # Central configuration
    ├── profiles/    # Person profiles
    ├── ROADMAP/     # Build tracking
    ├── Context/     # Shared context
    └── Logs/        # Build logs, decisions, reviews
```

## Commands

| Command | Purpose |
|---------|---------|
| `/setup` | Initial setup wizard |
| `/build start` | Create daily build log |
| `/roadmap` | Cross-domain status view |
| `/stage @domain` | Deep dive one domain |
| `/unblock` | Focus session on blocker |
| `/harvest` | What's ready to ship across domains |
| `/idea capture "text"` | Route idea to correct domain |
| `/sprint start` | Start a new sprint |
| `/weekly-reset` | Full weekly cycle |

## Key Conventions

- **@domain prefix** — Visual recognition for project folders
- **BUILD.md** — Stage checklist per domain
- **INDEX.md** — NOW/NEXT/LATER per domain
- **incubating/** — Work in progress
- **shipped/** — Published/released

## Build Stages

```
0. Concept → 1. Foundation → 2. Core Assets → 3. Soft Launch → 4. Growth → 5. Operating
```

## Config-Aware Skills

Skills read `SYSTEM/CONFIG.md` to determine:
- Which @domains exist and their signal words
- Who the people are (solo or duo mode)
- Routing rules for idea categorization
- Sprint settings and task ownership

**Pattern for config reading:**
1. Read `SYSTEM/CONFIG.md`
2. Parse the `domains:` list for folder names and signal words
3. Parse the `people:` list for names and roles
4. Use `{domain.folder}` instead of hardcoded paths
5. Fall back to `routing.default` for ambiguous content

## Routing

```
[Read CONFIG.md domains[] and match signal_words]
Unknown? → INCOMING/
```

## Git Workflow

- `main` = production (stable)
- `dev` = sandbox (testing)
- Conventional commits: `feat:`, `fix:`, `docs:`, `refactor:`, `chore:`

## Style

- Direct communication, no fluff
- Dyslexia-friendly (simple spelling, clear structure)
- Recognition over recall (visual patterns, flat hierarchy)
- Build logs over task lists (recognition, not shame)

## Available Skills

Domain skills are available via `/command` invocation (e.g. `/sprint start`, `/idea capture`).
See `.claude/skills/` for the full list. Skills with `invocation: auto` activate on keyword match.
