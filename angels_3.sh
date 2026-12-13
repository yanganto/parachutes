#!/usr/bin/env bash
# Script to download AI models using Ollama, setup opencode and CLAUDE.md config

# absolute path of this script's folder, so links work from any folder
script_dir="$(cd "$(dirname "$0")" && pwd)"

# setup config for opencode
mkdir -p ~/.config/opencode
ln -s "$script_dir/opencode/tui.json" ~/.config/opencode/tui.json
ln -s "$script_dir/opencode/AGENTS.md" ~/.config/opencode/AGENTS.md
echo "OpenCode config link successfully!"

# setup config for claude code
mkdir -p ~/.claude
ln -s "$script_dir/claude/CLAUDE.md" ~/.claude/CLAUDE.md
echo "CLAUDE.md link successfully!"
