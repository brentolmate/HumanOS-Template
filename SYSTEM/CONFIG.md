---
# HumanOS Configuration
# Edit this file to configure your personal knowledge system.
# Run /setup to generate this file interactively, or edit manually.
---

# System Configuration

system:
  name: "My Creative OS"
  version: "2.0.0"

# People — who uses this vault
# Solo mode: one person. Duo mode: two people.
people:
  - id: primary
    name: "Your Name"
    role: "Builder"
    profile: "SYSTEM/profiles/primary.md"
  # Uncomment for duo mode:
  # - id: secondary
  #   name: "Partner Name"
  #   role: "Connector"
  #   profile: "SYSTEM/profiles/secondary.md"

# Domains — your project folders
# Each domain gets an @folder with incubating/ and shipped/ subfolders.
# Signal words help the idea-router auto-categorize content.
# Stages: 0=Concept, 1=Foundation, 2=Core Assets, 3=Soft Launch, 4=Growth, 5=Operating
domains:
  - id: "project1"
    folder: "@example-project"
    label: "Example Project"
    description: "Your first project domain"
    signal_words: ["keyword1", "keyword2", "keyword3"]
    stage: 0
    status: "concept"
  - id: "brand1"
    folder: "@example-brand"
    label: "Example Brand"
    description: "Your personal brand"
    signal_words: ["personal", "brand", "content"]
    stage: 0
    status: "concept"

# Routing — fallback domain for ambiguous content
routing:
  default: "INCOMING"
  inbox: "INCOMING/"

# Sprint settings
sprint:
  duration_days: 14
  # Task assignment defaults (solo mode ignores owner field)
  # In duo mode, map task types to people:
  # task_owners:
  #   build: "primary"
  #   outreach: "secondary"
  #   content: "primary"
  #   admin: "secondary"

# Build log settings
build_log:
  path: "SYSTEM/Logs/Build"
  template: "SYSTEM/Logs/Build/BUILD-TEMPLATE.md"

# Content types available in this vault
content_types:
  - Article
  - Essay
  - Framework
  - Guide
  - Research
  - Tool
  - Course
  - Music
  - Visual

# Status progression for content
status_flow:
  - seed
  - draft
  - incubating
  - review
  - final
