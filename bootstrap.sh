#!/usr/bin/env bash
# bootstrap.sh — runs every numbered script in scripts/ in order.
# Safe to re-run; each script is idempotent.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPTS_DIR="$REPO_ROOT/scripts"

echo "==> macbook-setup: bootstrapping from $REPO_ROOT"
echo

for script in "$SCRIPTS_DIR"/[0-9][0-9]-*.sh; do
  name="$(basename "$script")"
  echo "────────────────────────────────────────────────────────────────"
  echo "▶ Running $name"
  echo "────────────────────────────────────────────────────────────────"
  bash "$script"
  echo
done

echo "✅ Bootstrap finished."
echo "   Open a new iTerm2 tab to load the new shell config."
echo "   See README.md for the manual steps that can't be automated."
