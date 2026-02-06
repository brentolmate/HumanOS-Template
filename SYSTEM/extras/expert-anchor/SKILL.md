---
name: expert-anchor
description: Synthesize expert frameworks with your context into optimal execution prompts.
invocation: user
allowed-tools: Read, Write
---

# Expert Anchor — Framework Synthesis

## Purpose
Take expert frameworks and synthesize them with your specific context to create actionable execution prompts.

---

## Commands

### /anchor "[framework]"
Synthesize a framework with your context.

**Usage:**
```
/anchor "Jobs to be Done"
/anchor "Blue Ocean Strategy" --domain @example-project
```

**What it does:**
1. Read the framework description
2. Read your domain context and profile
3. Generate a customized execution prompt
4. Output actionable steps specific to your situation
