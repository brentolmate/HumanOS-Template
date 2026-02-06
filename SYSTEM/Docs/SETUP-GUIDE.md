# HumanOS Setup Guide

Step-by-step walkthrough for configuring your HumanOS vault.

---

## Prerequisites

- **Claude Code** installed and working
- **Git** installed
- Optional: **Obsidian** for visual editing

---

## Step 1: Clone the Template

```bash
git clone https://github.com/[your-username]/HumanOS-Template.git my-vault
cd my-vault
```

Replace `my-vault` with whatever you want to call your vault.

---

## Step 2: Set Up Symlinks

Claude Code reads skills from `.claude/skills/`. The actual skill files live in `SYSTEM/skills/`. The setup script creates symlinks between them.

```bash
bash SYSTEM/setup-claude-links.sh
```

**What this does:**
- Links `.claude/skills/` → `SYSTEM/skills/`
- Links `.claude/agents/` → `SYSTEM/agents/` (if exists)
- Links `.claude/commands/` → `SYSTEM/commands/` (if exists)

**Why:** Obsidian syncs `SYSTEM/` across devices. `.claude/` symlinks are machine-specific.

**Run this on each machine** where you use the vault.

---

## Step 3: Run the Setup Wizard

Open Claude Code in your vault directory:

```bash
claude
```

Then run the setup wizard:

```
/setup
```

The wizard asks:

### 3a. Identity
- Your name
- Solo or duo mode
- Partner name (if duo)
- Neurodivergent profile (optional)

### 3b. Domains
- How many project domains (1-6)
- For each: name, description, signal words

### 3c. Config Generation
The wizard automatically:
- Writes `SYSTEM/CONFIG.md` with your settings
- Creates @domain folders with BUILD.md
- Creates your person INDEX file
- Pre-fills your profile

---

## Step 4: Verify Setup

```
/setup validate
```

This checks:
- CONFIG.md exists and is valid
- All domain folders exist
- Profile files exist
- Symlinks work
- INCOMING/ exists

All checks should pass. If not, the output tells you what to fix.

---

## Step 5: Customize Your Profile

Edit `SYSTEM/profiles/primary.md`:

- **Who I Am** — Your strengths, challenges, how AI helps
- **Operating Parameters** — How your brain works, accommodations
- **Communication Style** — How you want Claude to interact
- **Language Mappings** — "When I say X, do Y"

This is optional but makes all skills work better for you.

---

## Step 6: Set Up Writing Voice (Optional)

Edit `SYSTEM/Context/Writing Voice.md`:

- Tone and style characteristics
- Platform-specific voice
- Phrases you use / avoid
- Example writing

The post generator reads this file.

---

## Step 7: Start Building

```
/build start
```

Create your first build log and start working.

---

## Common Modifications

### Add a Domain Later
```
/setup add-domain "new-project"
```

### Add a Partner (Switch to Duo Mode)
```
/setup add-person "Partner Name"
```

### Add an Extra Skill
Copy from `SYSTEM/extras/[skill]/` to `SYSTEM/skills/[skill]/`.

### Create a Custom Skill
```
/skill-maker "my-custom-skill"
```

---

## Troubleshooting

### Skills not loading
Run `bash SYSTEM/setup-claude-links.sh` again. Symlinks may have broken.

### CONFIG.md errors
Run `/setup validate` to identify issues.

### Domains not routing
Check that `signal_words` in CONFIG.md match your content. Run `/idea capture "test" --domain your-domain` to test.

### Obsidian sync issues
Only `SYSTEM/` and skill files should be in git. Domain content syncs via Obsidian. Check `.gitignore` settings.

---

## Architecture Overview

```
CONFIG.md (your settings)
    |
    v
Skills read config → use domain.folder for paths
    |
    v
@domains/ (your content folders)
    |
    ├── incubating/ (WIP)
    └── shipped/ (done)
```

**All skills follow the same pattern:**
1. Read CONFIG.md
2. Iterate domains[] or people[]
3. Use {domain.folder} for paths
4. Fall back to INCOMING/ for unknown content
