---
name: post-generator
description: "Generate social media content using your configured voice profile. Reads voice from SYSTEM/profiles/ and SYSTEM/Context/Writing Voice.md. Supports X/Twitter, LinkedIn, Instagram, and blog formats."
invocation: user
allowed-tools: Read, Write
---

# Post Generator — Config-Aware Content Creation

## Purpose
Generate social media and content in your voice. Reads writing style from profile and Writing Voice.md.

**Config-aware:** Reads person profile and voice settings from CONFIG.md references.

---

## Config Reading Pattern

1. Read CONFIG.md `people:` to identify who's generating content
2. Read the person's profile file for voice characteristics
3. Read `SYSTEM/Context/Writing Voice.md` for detailed voice guide
4. Generate content matching the configured voice

---

## Commands

### /post [topic]
Generate a post on a topic.

**Usage:**
```
/post "Why neurodivergent minds thrive in the AI era"
/post "Lessons from building in public" --platform linkedin
/post "Quick thought on creativity" --platform x
```

**Flags:**
- `--platform [x|linkedin|instagram|blog]` — Target platform (default: x)
- `--person [id]` — Which person's voice (duo mode, default: primary)
- `--domain [domain-id]` — Tag with domain
- `--thread` — Generate as thread (X only)
- `--save` — Save to @domain/incubating/ instead of just displaying

**Flow:**
1. If no platform specified, ask via AskUserQuestion:
   - **X (Twitter)** — Short, punchy, scroll-stopping
   - **LinkedIn** — Professional, story-driven, 3-5 paragraphs
   - **Instagram** — Visual-first, caption format
   - **Blog** — Long-form, structured sections

2. Read person profile for voice characteristics
3. Read Writing Voice.md for style guide
4. Generate content matching voice + platform constraints
5. Present for review

---

## Platform Rules

### X / Twitter
- Single posts: 280 chars max for reach
- Threads: Multi-post deep dives
- Style: Compressed, punchy, pattern-recognition
- No hashtag spam

### LinkedIn
- 3-5 paragraphs
- Professional but personal
- Story -> Insight -> Takeaway format
- End with question or call to reflect

### Instagram
- Caption: Hook line + 3-5 lines + CTA
- Hashtag strategy (if configured in Writing Voice.md)
- Visual-first thinking

### Blog
- H2/H3 structure
- 800-2000 words
- SEO-friendly (if keyword provided)

---

## Voice Inheritance

The post generator builds voice from multiple sources (in priority order):

1. **Writing Voice.md** — Detailed voice guide with examples
2. **Person profile** — Communication style, personality
3. **Platform defaults** — Platform-specific adjustments

If Writing Voice.md is empty/missing, fall back to profile. If profile is minimal, use platform defaults with neutral professional tone.

---

## Output Format

```markdown
## Generated Post — [Platform]

**Topic:** [topic]
**Voice:** [person name]
**Domain:** [if tagged]

---

[Post content here]

---

**Actions:**
- /post [topic] --platform [other] — Try different platform
- Save to @domain/incubating/ — Archive for later
- Edit and post — Manual adjustments
```

---

## Error Handling

**Writing Voice.md empty:** Use profile voice only, suggest filling it out
**Profile minimal:** Use platform defaults, suggest completing profile
**No topic provided:** Ask "What do you want to post about?"
