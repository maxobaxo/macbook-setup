#!/usr/bin/env bash
# 07-git.sh — configure git globals and a global .gitignore.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# --- name + email ---------------------------------------------------------
current_name="$(git config --global user.name || true)"
current_email="$(git config --global user.email || true)"

if [[ -z "$current_name" ]]; then
  read -r -p "Your full name (for git commits): " name
  git config --global user.name "$name"
fi
if [[ -z "$current_email" ]]; then
  read -r -p "Your email (for git commits — use the one tied to GitHub): " email
  git config --global user.email "$email"
fi

# --- sensible defaults ----------------------------------------------------
git config --global init.defaultBranch main
git config --global pull.rebase true
git config --global rebase.autoStash true
git config --global push.autoSetupRemote true
git config --global push.default simple
git config --global fetch.prune true
git config --global diff.colorMoved zebra
git config --global merge.conflictstyle zdiff3
git config --global rerere.enabled true
git config --global core.editor "cursor --wait"   # opens in Cursor for commit messages

# --- global ignore --------------------------------------------------------
ln -sf "$REPO_ROOT/dotfiles/.gitignore_global" "$HOME/.gitignore_global"
git config --global core.excludesfile "$HOME/.gitignore_global"

echo "✓ Git configured for $(git config --global user.name) <$(git config --global user.email)>"
