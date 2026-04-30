#!/usr/bin/env bash
# 08-ssh-github.sh — generate an ed25519 SSH key, authenticate gh, and turn
# on SSH-based commit signing. Skips anything that's already done.

set -euo pipefail

KEY="$HOME/.ssh/id_ed25519"
EMAIL="$(git config --global user.email)"
if [[ -z "$EMAIL" ]]; then
  echo "git user.email is not set — run scripts/07-git.sh first." >&2
  exit 1
fi

# --- generate key ---------------------------------------------------------
mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"

if [[ ! -f "$KEY" ]]; then
  echo "==> Generating ed25519 SSH key for $EMAIL..."
  ssh-keygen -t ed25519 -C "$EMAIL" -f "$KEY" -N ""
else
  echo "✓ SSH key already exists at $KEY"
fi

# --- macOS keychain agent -------------------------------------------------
cat > "$HOME/.ssh/config" <<EOF
Host github.com
  HostName github.com
  User git
  AddKeysToAgent yes
  UseKeychain yes
  IdentityFile $KEY
EOF
chmod 600 "$HOME/.ssh/config"

ssh-add --apple-use-keychain "$KEY" 2>/dev/null || ssh-add "$KEY"

# --- gh auth (also uploads the SSH key) -----------------------------------
if ! gh auth status >/dev/null 2>&1; then
  echo "==> Logging into GitHub via gh CLI..."
  echo "    Choose: GitHub.com → SSH → Upload your existing key → Login with web browser"
  gh auth login
else
  echo "✓ gh already authenticated as $(gh api user --jq .login)"
fi

# --- SSH commit signing ---------------------------------------------------
echo "==> Configuring SSH commit signing..."
git config --global gpg.format ssh
git config --global user.signingkey "$KEY.pub"
git config --global commit.gpgsign true
git config --global tag.gpgsign true

# Tell git which keys to trust as valid signers (your own).
ALLOWED_SIGNERS="$HOME/.ssh/allowed_signers"
echo "$EMAIL $(cat "$KEY.pub")" > "$ALLOWED_SIGNERS"
git config --global gpg.ssh.allowedSignersFile "$ALLOWED_SIGNERS"

# --- upload signing key to GitHub -----------------------------------------
echo "==> Uploading SSH key to GitHub as a *signing* key..."
if gh ssh-key list --json title,key 2>/dev/null \
    | grep -q "$(awk '{print $2}' "$KEY.pub")"; then
  echo "✓ Signing key already on GitHub."
else
  gh ssh-key add "$KEY.pub" --type signing --title "$(hostname) ($(date +%Y-%m-%d))" || \
    echo "  (couldn't auto-add — paste $(cat "$KEY.pub") at https://github.com/settings/ssh/new)"
fi

cat <<EOF

✓ SSH + signing set up.
  Test with:   ssh -T git@github.com
  Sign test:   git commit --allow-empty -S -m "test signed commit"
EOF
