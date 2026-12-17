#!/usr/bin/env bash
# install/copilot.sh — link agent-config into GitHub Copilot for JetBrains IDEs.
#
# Usage:
#   ./install/copilot.sh             # install (idempotent)
#   ./install/copilot.sh --dry-run   # show what would happen
#   ./install/copilot.sh --uninstall # remove links created by this script
#
# Skills need Settings > GitHub Copilot > Chat > Agent > skills enabled
# (preview at the time of writing). Restart the IDE after installing.

# shellcheck source=install/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

usage() { sed -n '2,10p' "${BASH_SOURCE[0]}"; }
parse_flags "$@"

case "$(uname -s)" in
  MINGW*|MSYS*|CYGWIN*)
    INTELLIJ_DIR="$LOCALAPPDATA/github-copilot/intellij"
    echo "note: on Windows, enable Developer Mode and export MSYS=winsymlinks:nativestrict," >&2
    echo "      or ln -s silently copies files instead of linking them." >&2
    ;;
  *)
    INTELLIJ_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/github-copilot/intellij"
    ;;
esac
SKILLS_DIR="$HOME/.copilot/skills"
echo "target: $INTELLIJ_DIR, $SKILLS_DIR"

# Same instructions for chat (ask) and agent mode.
link_file "instructions/global.md" "$INTELLIJ_DIR/global-copilot-instructions.md"
link_file "instructions/global.md" "$INTELLIJ_DIR/global-agents-instructions.md"
link_skills "$SKILLS_DIR"
