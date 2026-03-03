#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install Node.js dependencies
if [ -f "$CLAUDE_PROJECT_DIR/package.json" ]; then
  echo "Installing npm dependencies..."
  cd "$CLAUDE_PROJECT_DIR"
  npm install
fi

# Install Python dependencies with uv
if [ -f "$CLAUDE_PROJECT_DIR/pyproject.toml" ]; then
  echo "Installing Python dependencies with uv..."
  cd "$CLAUDE_PROJECT_DIR"
  uv sync
fi

echo "Session start setup complete."
