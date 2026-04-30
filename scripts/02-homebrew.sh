#!/usr/bin/env bash
# 02-homebrew.sh — install Homebrew (Apple Silicon aware) and run `brew bundle`.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if ! command -v brew >/dev/null 2>&1; then
  echo "==> Installing Homebrew..."
  NONINTERACTIVE=1 /bin/bash -c \
    "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# Make `brew` available in this shell (Apple Silicon installs to /opt/homebrew).
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

echo "✓ Homebrew: $(brew --version | head -n1)"

echo "==> brew update"
brew update

echo "==> brew bundle (installing everything in $REPO_ROOT/Brewfile)"
brew bundle --file="$REPO_ROOT/Brewfile"

echo "✓ Homebrew packages installed."
