---
name: excalidraw
description: Generate architecture diagrams as .excalidraw files. Use when the user asks to visualize structure, create diagrams, or map systems.
invocation: user
allowed-tools: Read, Write, Glob
---

# Excalidraw Diagram Generator

## Purpose
Generate .excalidraw files for architecture diagrams, system maps, and visual documentation.

---

## Commands

### /diagram "[description]"
Generate an excalidraw diagram.

**Usage:**
```
/diagram "vault structure"
/diagram "content pipeline flow"
/diagram "domain relationships"
```

**What it does:**
1. Analyze the requested visualization
2. Generate .excalidraw JSON format
3. Save to specified location or SYSTEM/Docs/diagrams/
