#!/usr/bin/env bash
# 09-cursor-claude.sh — wire up the `cursor` shell command and install the
# Claude Code CLI globally.

set -euo pipefail

# --- `cursor` CLI ---------------------------------------------------------
# Cursor ships a CLI shim inside the .app bundle; when installed via
# Homebrew Cask it's at:
CURSOR_BIN_SRC="/Applications/Cursor.app/Contents/Resources/app/bin/cursor"

if [[ -x "$CURSOR_BIN_SRC" ]]; then
  mkdir -p "$HOME/.local/bin"
  ln -sf "$CURSOR_BIN_SRC" "$HOME/.local/bin/cursor"
  echo "✓ 'cursor' available at ~/.local/bin/cursor (already on PATH via .zshrc)"
else
  cat <<EOF
⚠ Couldn't find Cursor's CLI at $CURSOR_BIN_SRC.
  Open Cursor once, then run:
    Cmd+Shift+P → "Shell Command: Install 'cursor' command in PATH"
EOF
fi

# --- Claude Code ----------------------------------------------------------
if ! command -v node >/dev/null 2>&1; then
  echo "Node isn't on PATH — run scripts/05-node.sh first." >&2
  exit 1
fi

if ! command -v claude >/dev/null 2>&1; then
  echo "==> Installing Claude Code (@anthropic-ai/claude-code)..."
  npm install -g @anthropic-ai/claude-code
else
  echo "✓ Claude Code already installed: $(claude --version 2>/dev/null || echo 'installed')"
fi

cat <<'EOF'

Next: run `claude` in any project directory to start. The first run will
prompt you to authenticate (API key or web login).

Tip: project conventions for Claude Code / Cursor live in an AGENTS.md file
at the repo root. There's a starter copy in cursor-rules-starter/AGENTS.md
that you can drop into new projects.
EOF
