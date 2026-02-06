#!/bin/bash

# Claude Code Symlink Setup for HumanOS
# Run on each machine after cloning the vault to create local symlinks
#
# Architecture:
#   - Files live in SYSTEM/skills|agents|commands/ (synced by Obsidian)
#   - Vault .claude/ contains symlinks to SYSTEM/ (machine-specific, not synced)
#   - Claude Code reads from project .claude/ (vault), not home ~/.claude/

set -e

# Auto-detect vault root (directory containing this script's parent)
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VAULT="$(dirname "$SCRIPT_DIR")"
SYSTEM_DIR="$VAULT/SYSTEM"
CLAUDE_VAULT="$VAULT/.claude"

echo "Setting up Claude Code symlinks..."
echo "Vault: $VAULT"
echo ""

# Ensure .claude directory exists
mkdir -p "$CLAUDE_VAULT"

# Create symlinks in vault .claude/ only
echo "Creating symlinks in $CLAUDE_VAULT (Claude Code reads from project .claude/):"
for dir in skills agents commands; do
    if [ -d "$SYSTEM_DIR/$dir" ]; then
        # Remove existing directory (ln -sfn only replaces symlinks, not dirs)
        if [ -d "$CLAUDE_VAULT/$dir" ] && [ ! -L "$CLAUDE_VAULT/$dir" ]; then
            echo "  Removing existing directory: $dir"
            rm -rf "$CLAUDE_VAULT/$dir"
        fi
        ln -sfnv "$SYSTEM_DIR/$dir" "$CLAUDE_VAULT/$dir"
    else
        echo "  Skipping $dir (not found in SYSTEM/)"
    fi
done

echo ""
echo "Verification:"
ls -la "$CLAUDE_VAULT/" | grep -E "skills|agents|commands" || echo "  No symlinks found — check SYSTEM/ directory"

echo ""
echo "Done! Symlinks created."
echo ""
echo "Next steps:"
echo "  1. Edit SYSTEM/CONFIG.md with your settings"
echo "  2. Run /setup in Claude Code to configure your vault"
