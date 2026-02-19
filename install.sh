#!/bin/bash
# Claude Code Config Installer
# Creates symlinks from this repo to ~/.claude/

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "Installing Claude Code config..."

for dir in agents rules skills commands hooks; do
  if [ -d "$SCRIPT_DIR/$dir" ]; then
    if [ -d "$CLAUDE_DIR/$dir" ] || [ -L "$CLAUDE_DIR/$dir" ]; then
      echo "Backing up existing $CLAUDE_DIR/$dir to $CLAUDE_DIR/$dir.bak"
      mv "$CLAUDE_DIR/$dir" "$CLAUDE_DIR/$dir.bak"
    fi
    ln -sf "$SCRIPT_DIR/$dir" "$CLAUDE_DIR/$dir"
    echo "  Linked $dir/"
  fi
done

echo "Done! Restart Claude Code to apply changes."
