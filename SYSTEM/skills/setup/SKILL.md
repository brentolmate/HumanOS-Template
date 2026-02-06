---
name: setup
description: "Interactive setup wizard for HumanOS. Walks through identity, domains, and config generation. Run once after cloning, or again to modify configuration."
invocation: user
allowed-tools: Read, Write, Edit, Bash, Glob
---

# Setup Wizard — HumanOS Onboarding

## Purpose
Interactive onboarding that configures a fresh HumanOS vault. Generates CONFIG.md, creates domain folders, and validates the setup.

---

## Commands

### /setup
Run the full interactive setup wizard.

**Usage:**
```
/setup
```

**Flow:**

#### Step 1: Identity
Ask the user (using AskUserQuestion):

**Question 1:** "What's your name?"
- Free text input

**Question 2:** "Do you work solo or with a partner?"
- **Solo** — One person, single column sprints
- **Duo** — Two people, split columns and handoffs

**Question 3:** (If duo) "What's your partner's name?"
- Free text input

**Question 4:** "Do you identify as neurodivergent?"
- **Yes — Dyslexic** — Visual-spatial strengths, text processing challenges
- **Yes — ADHD** — Burst energy, initiation challenges
- **Yes — AuDHD** — Pattern recognition + energy management
- **Yes — Other** — Custom accommodations
- **No / Prefer not to say** — Standard setup

#### Step 2: Domains
Ask the user:

**Question 1:** "How many project domains do you want? (1-6)"
- Options: 1, 2, 3, 4-6

**For each domain, ask:**
- "Domain name?" (becomes @domain-name folder)
- "Short description?"
- "3-5 signal words for auto-routing?" (comma-separated)

#### Step 3: Config Generation

**What it does:**
1. Generate `SYSTEM/CONFIG.md` with user's answers:
   - system.name based on user's name
   - people[] with name, role, profile path
   - domains[] with id, folder, label, description, signal_words
   - Set all domains to stage: 0, status: "concept"
2. Create @domain folders for each domain:
   - `@domain-name/BUILD.md` (from template)
   - `@domain-name/incubating/ideas/` (empty)
   - `@domain-name/shipped/` (empty)
3. Create person INDEX files:
   - `@[name]-INDEX.md` with NOW/NEXT/LATER template
4. Update `.claude/CLAUDE.md` routing section with actual domains
5. Pre-fill `SYSTEM/profiles/primary.md` with name and ND type

#### Step 4: Validation

Run checks:
1. All domain folders exist with BUILD.md
2. CONFIG.md is valid YAML
3. SYSTEM/profiles/primary.md exists
4. Symlinks are working (if setup-claude-links.sh was run)

**Output:**
```
Setup Complete!

System: [name]
People: [name(s)]
Domains: @domain-1, @domain-2, ...
Mode: Solo / Duo

All checks passed. Run /build start to create your first build log.
```

---

### /setup validate
Run validation checks without modifying anything.

**Usage:**
```
/setup validate
```

**Checks:**
1. CONFIG.md exists and is parseable
2. All domains from config have folders
3. All domains have BUILD.md
4. Profile files exist for all people
5. Symlinks resolve (skills, agents, commands)
6. INCOMING/ folder exists

**Output:**
```
Validation Results:

[PASS] CONFIG.md exists and valid
[PASS] @domain-1/ folder exists with BUILD.md
[PASS] @domain-2/ folder exists with BUILD.md
[PASS] SYSTEM/profiles/primary.md exists
[PASS] Symlinks: skills -> SYSTEM/skills
[PASS] INCOMING/ exists

All 6 checks passed.
```

---

### /setup add-domain "[name]"
Add a new domain to an existing setup.

**Usage:**
```
/setup add-domain "new-project"
```

**What it does:**
1. Ask for description and signal words
2. Add to CONFIG.md domains[] list
3. Create @new-project/ folder with BUILD.md, incubating/, shipped/
4. Update CLAUDE.md routing section
5. Confirm addition

---

### /setup add-person "[name]"
Add a second person (switch from solo to duo mode).

**Usage:**
```
/setup add-person "Partner Name"
```

**What it does:**
1. Add to CONFIG.md people[] list
2. Create SYSTEM/profiles/secondary.md
3. Create person INDEX file
4. Update sprint settings for duo mode

---

## Templates

### INDEX Template (created per person)
```markdown
---
type: dashboard
person: [name]
updated: YYYY-MM-DD
---

# [Name] — Dashboard

## NOW (This Week)
- [ ] [First priority]

## NEXT (2 Weeks)
- [ ] [Upcoming work]

## LATER (Backlog)
- [ ] [Future ideas]
```

### BUILD.md Template (created per domain)
Uses the same template as @example-project/BUILD.md with domain name filled in.

---

## Error Handling

**CONFIG.md already exists:** Ask "Overwrite or modify existing config?"
**Domain folder already exists:** Skip creation, note it exists
**Invalid domain name:** Must be lowercase, hyphens only, no spaces
**Symlinks not set up:** Warn and provide setup-claude-links.sh command
