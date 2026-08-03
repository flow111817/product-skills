#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_DIR="$HOME/.config/opencode"

echo "Installing opencode skills..."

# Create directories if not exist
mkdir -p "$CONFIG_DIR/skills"
mkdir -p "$CONFIG_DIR/command"

# Copy skills
if [ -d "$SCRIPT_DIR/skills" ]; then
    for skill in "$SCRIPT_DIR/skills"/*/; do
        skill_name=$(basename "$skill")
        rm -rf "$CONFIG_DIR/skills/$skill_name"
        cp -r "$skill" "$CONFIG_DIR/skills/"
        echo "  Installed skill: $skill_name"
    done
fi

# Copy commands
if [ -d "$SCRIPT_DIR/commands" ]; then
    for cmd in "$SCRIPT_DIR/commands"/*.md; do
        [ -f "$cmd" ] || continue
        cmd_name=$(basename "$cmd")
        cp "$cmd" "$CONFIG_DIR/command/"
        echo "  Installed command: $cmd_name"
    done
fi

echo -e "\nDone! Restart opencode to activate."