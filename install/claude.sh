#!/usr/bin/env bash
# install/claude.sh — link agent-config into Claude Code's user config dir.
#
# Usage:
#   ./install/claude.sh             # install (idempotent)
#   ./install/claude.sh --dry-run   # show what would happen
#   ./install/claude.sh --uninstall # remove links created by this script
#
# Honors CLAUDE_CONFIG_DIR if set (defaults to ~/.claude).

# shellcheck source=install/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

usage() { sed -n '2,9p' "${BASH_SOURCE[0]}"; }
parse_flags "$@"

TARGET_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
echo "target: $TARGET_DIR"

link_file "instructions/global.md" "$TARGET_DIR/CLAUDE.md"
link_skills "$TARGET_DIR/skills"
