---
name: song-generator
description: "Generate song lyrics and music concepts. Generic template — customize with your artist profile and genre preferences."
invocation: user
allowed-tools: Read, Write
---

# Song Generator — Generic Music Template

## Purpose
Generate song lyrics and music concepts. Customize this skill with your artist profile.

---

## Setup

Before using, create your artist profile:
1. Define genre/style preferences
2. Define lyrical themes
3. Set BPM range and key preferences
4. Add example lyrics that capture your style

Store in: `SYSTEM/Context/Artist Profile.md`

---

## Commands

### /song "[topic]"
Generate lyrics on a topic.

**Usage:**
```
/song "letting go of perfectionism"
/song "finding your voice" --style introspective
```

**Flags:**
- `--style [style]` — Lyrical style
- `--bpm [number]` — Target BPM
- `--structure [verse-chorus|freestyle|spoken-word]` — Song structure

**Flow:**
1. Read artist profile (if exists)
2. Generate lyrics matching style
3. Suggest BPM and key
4. Output in music-production-ready format
