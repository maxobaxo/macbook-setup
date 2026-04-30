#!/usr/bin/env bash
# 05-node.sh — install nvm, latest LTS Node, then pnpm + yarn.

set -euo pipefail

NVM_DIR="${NVM_DIR:-$HOME/.nvm}"

if [[ ! -d "$NVM_DIR" ]]; then
  echo "==> Installing nvm..."
  PROFILE=/dev/null bash -c \
    "curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash"
fi

export NVM_DIR
# shellcheck disable=SC1091
\. "$NVM_DIR/nvm.sh"

echo "==> Installing latest LTS Node..."
nvm install --lts
nvm alias default 'lts/*'
nvm use default

echo "✓ Node:  $(node -v)"
echo "✓ npm:   $(npm -v)"

echo "==> Installing pnpm and yarn globally..."
npm install -g pnpm yarn

echo "✓ pnpm:  $(pnpm -v)"
echo "✓ yarn:  $(yarn -v)"
