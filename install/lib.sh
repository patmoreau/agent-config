#!/usr/bin/env bash
# install/lib.sh — shared helpers for the per-agent install scripts.
#
# Each installer sources this file, describes its links with link_file /
# link_skills, and calls main "$@". Links are made per item, so anything
# else living in the agent's folders is left alone.
#
# Flags handled by main:
#   --dry-run    show what would happen
#   --uninstall  remove links that point into this repo
#
# Existing real files/dirs at a target are moved to <target>.bak.<timestamp>,
# never deleted.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
DRY_RUN=0
UNINSTALL=0

run() {
  if (( DRY_RUN )); then echo "  [dry-run] $*"; else "$@"; fi
}

# link_file <repo-relative source> <absolute target>
link_file() {
  local src="$REPO_ROOT/$1" dst="$2"

  if (( UNINSTALL )); then
    if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
      echo "unlink $dst"
      run rm "$dst"
    fi
    return
  fi

  if [[ ! -e "$src" ]]; then
    echo "skip   $dst (no $1 in repo)"
    return
  fi

  if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
    echo "ok     $dst"
    return
  fi

  if [[ -L "$dst" ]]; then
    echo "relink $dst (was -> $(readlink "$dst"))"
    run rm "$dst"
  elif [[ -e "$dst" ]]; then
    echo "backup $dst -> $dst.bak.$STAMP"
    run mv "$dst" "$dst.bak.$STAMP"
  else
    echo "link   $dst"
  fi

  run mkdir -p "$(dirname "$dst")"
  run ln -s "$src" "$dst"
}

# link_skills <absolute skills dir>
# Links every skills/<name>/ folder, then removes links to skills that no
# longer exist in the repo.
link_skills() {
  local target_dir="$1" dir name link

  for dir in "$REPO_ROOT"/skills/*/; do
    [[ -d "$dir" ]] || continue
    name="$(basename "$dir")"
    if [[ ! -f "$dir/SKILL.md" ]] || ! grep -q '^name:' "$dir/SKILL.md" \
      || ! grep -q '^description:' "$dir/SKILL.md"; then
      echo "warn   skills/$name: missing SKILL.md or name/description" >&2
    fi
    link_file "skills/$name" "$target_dir/$name"
  done

  # Prune links into this repo whose skill was deleted or renamed.
  [[ -d "$target_dir" ]] || return 0
  for link in "$target_dir"/*; do
    if [[ -L "$link" && "$(readlink "$link")" == "$REPO_ROOT/skills/"* && ! -e "$link" ]]; then
      echo "prune  $link"
      run rm "$link"
    fi
  done
}

# parse_flags "$@" -- reads the flags above; the caller defines usage().
parse_flags() {
  local arg
  for arg in "$@"; do
    case "$arg" in
      --dry-run)   DRY_RUN=1 ;;
      --uninstall) UNINSTALL=1 ;;
      -h|--help)   usage; exit 0 ;;
      *) echo "Unknown option: $arg" >&2; exit 1 ;;
    esac
  done
  echo "repo: $REPO_ROOT"
}
