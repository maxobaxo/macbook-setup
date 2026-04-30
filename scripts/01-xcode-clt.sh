#!/usr/bin/env bash
# 01-xcode-clt.sh — install Xcode Command Line Tools (git, cc, make, etc.)
# Required before Homebrew can install most formulae.

set -euo pipefail

if xcode-select -p >/dev/null 2>&1; then
  echo "✓ Xcode Command Line Tools already installed at: $(xcode-select -p)"
  exit 0
fi

echo "==> Triggering Xcode CLT install (a GUI dialog will appear)..."
xcode-select --install || true

echo "Waiting for Command Line Tools install to complete..."
until xcode-select -p >/dev/null 2>&1; do
  sleep 5
done

echo "✓ Xcode Command Line Tools installed."
