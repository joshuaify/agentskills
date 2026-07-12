#!/usr/bin/env bash
# Install an AgentSkills skill folder to one or more AI IDE skill directories.
# Usage:
#   ./scripts/install-skill.sh <skill-name> [--all] [--global] [--project DIR]
#   ./scripts/install-skill.sh ndpc-ndpa-compliance --all --global
#   ./scripts/install-skill.sh ndpc-ndpa-compliance --cursor --claude --project ~/my-app

set -euo pipefail

SKILL_NAME="${1:-}"
shift || true

if [[ -z "$SKILL_NAME" ]]; then
  echo "Usage: $0 <skill-name> [--all|--cursor|--claude|--antigravity|--windsurf|--agents] [--global] [--project DIR]" >&2
  exit 1
fi

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILL_SRC="$REPO_ROOT/$SKILL_NAME"

if [[ ! -f "$SKILL_SRC/SKILL.md" ]]; then
  echo "Error: $SKILL_SRC/SKILL.md not found" >&2
  exit 1
fi

INSTALL_ALL=false
INSTALL_GLOBAL=false
INSTALL_CURSOR=false
INSTALL_CLAUDE=false
INSTALL_ANTIGRAVITY=false
INSTALL_WINDSURF=false
INSTALL_AGENTS=false
PROJECT_DIR=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --all) INSTALL_ALL=true ;;
    --global) INSTALL_GLOBAL=true ;;
    --cursor) INSTALL_CURSOR=true ;;
    --claude) INSTALL_CLAUDE=true ;;
    --antigravity) INSTALL_ANTIGRAVITY=true ;;
    --windsurf) INSTALL_WINDSURF=true ;;
    --agents) INSTALL_AGENTS=true ;;
    --project)
      PROJECT_DIR="${2:?--project requires a directory}"
      shift
      ;;
    -h|--help)
      sed -n '2,6p' "$0"
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      exit 1
      ;;
  esac
  shift
done

if $INSTALL_ALL; then
  INSTALL_CURSOR=true
  INSTALL_CLAUDE=true
  INSTALL_ANTIGRAVITY=true
  INSTALL_WINDSURF=true
  INSTALL_AGENTS=true
fi

if ! $INSTALL_CURSOR && ! $INSTALL_CLAUDE && ! $INSTALL_ANTIGRAVITY && ! $INSTALL_WINDSURF && ! $INSTALL_AGENTS && [[ -z "$PROJECT_DIR" ]]; then
  echo "Error: pick at least one target (--all, --cursor, --claude, --antigravity, --windsurf, --agents, or --project)" >&2
  exit 1
fi

copy_skill() {
  local dest="$1"
  mkdir -p "$(dirname "$dest")"
  rm -rf "$dest"
  cp -R "$SKILL_SRC" "$dest"
  echo "  -> $dest"
}

echo "Installing $SKILL_NAME from $SKILL_SRC"

if $INSTALL_GLOBAL; then
  echo "Global (personal):"
  $INSTALL_CURSOR && copy_skill "$HOME/.cursor/skills/$SKILL_NAME"
  $INSTALL_CLAUDE && copy_skill "$HOME/.claude/skills/$SKILL_NAME"
  $INSTALL_ANTIGRAVITY && copy_skill "$HOME/.gemini/config/skills/$SKILL_NAME"
  $INSTALL_WINDSURF && copy_skill "$HOME/.codeium/windsurf/skills/$SKILL_NAME"
  $INSTALL_AGENTS && copy_skill "$HOME/.agents/skills/$SKILL_NAME"
fi

if [[ -n "$PROJECT_DIR" ]]; then
  PROJECT_DIR="$(cd "$PROJECT_DIR" && pwd)"
  echo "Project ($PROJECT_DIR):"
  $INSTALL_CURSOR && copy_skill "$PROJECT_DIR/.cursor/skills/$SKILL_NAME"
  $INSTALL_CLAUDE && copy_skill "$PROJECT_DIR/.claude/skills/$SKILL_NAME"
  $INSTALL_ANTIGRAVITY && copy_skill "$PROJECT_DIR/.agents/skills/$SKILL_NAME"
  $INSTALL_WINDSURF && copy_skill "$PROJECT_DIR/.windsurf/skills/$SKILL_NAME"
  $INSTALL_AGENTS && copy_skill "$PROJECT_DIR/.agents/skills/$SKILL_NAME"
fi

if ! $INSTALL_GLOBAL && [[ -z "$PROJECT_DIR" ]]; then
  echo "Tip: add --global for personal install and/or --project /path/to/repo for team repo install" >&2
fi

echo "Done."
