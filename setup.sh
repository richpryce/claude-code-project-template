#!/usr/bin/env bash
set -euo pipefail

# Project Template Setup
# Usage: ./setup.sh <project-name>

PROJECT_NAME="${1:-}"
BEADS_STATUS="Beads was not initialized; install 'bd' and initialize it before tracked work."

if [ -z "$PROJECT_NAME" ]; then
  echo "Usage: ./setup.sh <project-name>"
  echo ""
  echo "Example:"
  echo "  ./setup.sh my-app    # Creates ~/my-app"
  exit 1
fi

DEST="$HOME/$PROJECT_NAME"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ -d "$DEST" ]; then
  echo "Error: $DEST already exists"
  exit 1
fi

echo "Creating project: $PROJECT_NAME"

# Copy template
cp -r "$SCRIPT_DIR" "$DEST"

# Clean up template artifacts and force fresh local workflow state
cd "$DEST"
rm -rf .git .beads setup.sh

# Initialize git
git init
git add -A
git commit -m "chore: initialize from project template"

# Initialize beads without rewriting the template's canonical AGENTS.md
if command -v bd &>/dev/null; then
  bd init --non-interactive --skip-agents
  bd hooks install
  BEADS_STATUS="Beads was initialized fresh with Git hooks."
  echo ""
  echo "Beads initialized with git hooks."
else
  echo ""
  echo "Warning: 'bd' not found. Install beads and run:"
  echo "  cd $DEST && bd init --non-interactive --skip-agents && bd hooks install"
fi

if command -v openspec &>/dev/null; then
  echo ""
  echo "OpenSpec detected. Optional next step in your new project:"
  echo "  cd $DEST && openspec update"
fi

echo ""
echo "Project '$PROJECT_NAME' is ready at $DEST"
echo ""
echo "Next steps:"
echo "  cd $DEST"
echo "  claude"
echo "  > /brain-dump"
echo ""
echo "Notes:"
echo "  - $BEADS_STATUS"
echo "  - OpenSpec is scaffold-only until you create a real artifact via /brain-dump or openspec commands."
