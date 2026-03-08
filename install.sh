#!/bin/bash

# AI Chief of Staff - Bootstrap Installer
# Sets up ~/.claude/ directory structure and copies template files.
# Personalization happens inside Claude Code via /onboard.
#
# Usage:
#   ./install.sh           # Skip existing files
#   ./install.sh --force   # Overwrite all template files

set -euo pipefail

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
FORCE=false

# Parse flags
for arg in "$@"; do
  case "$arg" in
    --force) FORCE=true ;;
    *)
      echo "Unknown argument: $arg"
      echo "Usage: ./install.sh [--force]"
      exit 1
      ;;
  esac
done

print_header() {
  echo ""
  echo -e "${BOLD}========================================================${NC}"
  echo -e "${BOLD}   AI Chief of Staff — Bootstrap Installer${NC}"
  echo -e "${BOLD}========================================================${NC}"
  echo ""
  if [ "$FORCE" = true ]; then
    echo -e "${YELLOW}--force mode: existing template files will be overwritten.${NC}"
    echo ""
  fi
}

check_claude_cli() {
  if ! command -v claude >/dev/null 2>&1; then
    echo -e "${YELLOW}Warning: Claude Code CLI not found.${NC}"
    echo "Install it from: https://docs.anthropic.com/en/docs/claude-code"
    echo ""
    read -r -p "Continue setup anyway? (y/N): " CONTINUE_ANYWAY
    if [[ ! "$CONTINUE_ANYWAY" =~ ^[Yy]$ ]]; then
      exit 1
    fi
  fi
}

prepare_directories() {
  echo "Creating directories..."
  mkdir -p "$CLAUDE_DIR"
  mkdir -p "$CLAUDE_DIR/contacts"
  mkdir -p "$CLAUDE_DIR/commands"
  mkdir -p "$CLAUDE_DIR/objectives"
  mkdir -p "$CLAUDE_DIR/task-outputs"
  mkdir -p "$CLAUDE_DIR/logs"
  echo -e "  ${GREEN}Done${NC}"
  echo ""
}

copy_file() {
  local src="$1"
  local dest="$2"

  if [ "$FORCE" = true ] || [ ! -f "$dest" ]; then
    cp "$src" "$dest"
    if [ "$FORCE" = true ] && [ -f "$dest" ]; then
      echo "  Updated: $dest"
    else
      echo "  Created: $dest"
    fi
  else
    echo -e "  ${YELLOW}Skipped (already exists):${NC} $dest"
  fi
}

install_templates() {
  echo "Installing template files..."

  copy_file "$SCRIPT_DIR/CLAUDE.md"     "$CLAUDE_DIR/CLAUDE.md"
  copy_file "$SCRIPT_DIR/my-tasks.yaml" "$CLAUDE_DIR/my-tasks.yaml"
  copy_file "$SCRIPT_DIR/schedules.yaml" "$CLAUDE_DIR/schedules.yaml"

  if [ -f "$SCRIPT_DIR/contacts/example-contact.md" ]; then
    copy_file "$SCRIPT_DIR/contacts/example-contact.md" "$CLAUDE_DIR/contacts/example-contact.md"
  fi

  for cmd in "$SCRIPT_DIR/commands/"*.md; do
    if [ -f "$cmd" ]; then
      copy_file "$cmd" "$CLAUDE_DIR/commands/$(basename "$cmd")"
    fi
  done

  echo ""
}

print_summary() {
  echo -e "${BOLD}========================================================${NC}"
  echo -e "${GREEN}${BOLD}Bootstrap Complete${NC}"
  echo -e "${BOLD}========================================================${NC}"
  echo ""
  echo "Template files installed to: $CLAUDE_DIR/"
  echo ""
  echo -e "${BOLD}Next: personalize your setup inside Claude Code${NC}"
  echo ""
  echo "  1) Open Claude Code:"
  echo "       claude"
  echo ""
  echo "  2) Run the onboarding wizard:"
  echo "       /onboard"
  echo ""
  echo "     Claude will ask questions conversationally."
  echo "     You can skip anything, go back, and revise."
  echo "     It takes about 5 minutes."
  echo ""
  echo -e "${YELLOW}Tip:${NC} Re-run with --force to refresh template files later:"
  echo "     ./install.sh --force"
  echo ""
}

main() {
  print_header
  check_claude_cli
  prepare_directories
  install_templates
  print_summary
}

main "$@"
