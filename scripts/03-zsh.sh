#!/usr/bin/env bash
# 03-zsh.sh — Oh My Zsh + Starship + helpful plugins, then drop in our dotfiles.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Oh My Zsh
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  echo "==> Installing Oh My Zsh..."
  RUNZSH=no KEEP_ZSHRC=yes sh -c \
    "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
  echo "✓ Oh My Zsh already installed."
fi

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

# zsh-autosuggestions and zsh-syntax-highlighting were installed by brew, but
# OMZ also expects plugin folders under $ZSH_CUSTOM/plugins. We symlink the
# brew-installed scripts so OMZ can load them via the plugins=(...) array.
mkdir -p "$ZSH_CUSTOM/plugins/zsh-autosuggestions" \
         "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"

BREW_PREFIX="$(brew --prefix)"
ln -sf "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" \
  "$ZSH_CUSTOM/plugins/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh"
ln -sf "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" \
  "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh"

# Drop in our dotfiles (back up existing ones first).
backup() {
  local f="$1"
  if [[ -f "$f" && ! -L "$f" ]]; then
    mv "$f" "$f.backup-$(date +%Y%m%d%H%M%S)"
    echo "  (backed up existing $f)"
  fi
}

echo "==> Installing dotfiles..."
backup "$HOME/.zshrc"
ln -sf "$REPO_ROOT/dotfiles/.zshrc" "$HOME/.zshrc"

mkdir -p "$HOME/.config"
backup "$HOME/.config/starship.toml"
ln -sf "$REPO_ROOT/dotfiles/starship.toml" "$HOME/.config/starship.toml"

# Make zsh the login shell if it isn't already.
ZSH_PATH="$(command -v zsh)"
if ! grep -q "^$ZSH_PATH$" /etc/shells; then
  echo "$ZSH_PATH" | sudo tee -a /etc/shells >/dev/null
fi
if [[ "$SHELL" != "$ZSH_PATH" ]]; then
  echo "==> Changing login shell to $ZSH_PATH (you'll be prompted for your password)..."
  chsh -s "$ZSH_PATH"
fi

echo "✓ Shell configured. Open a new tab to load it."
