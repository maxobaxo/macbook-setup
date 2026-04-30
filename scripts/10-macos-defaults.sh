#!/usr/bin/env bash
# 10-macos-defaults.sh — opinionated macOS tweaks. Re-run any time.
# Source: https://macos-defaults.com/ + personal preferences.

set -euo pipefail

echo "==> Applying macOS defaults (some changes need a logout/restart)..."

# ---------- Finder ----------
defaults write com.apple.finder AppleShowAllFiles -bool true            # show hidden files
defaults write NSGlobalDomain AppleShowAllExtensions -bool true         # show all file extensions
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"     # search current folder by default
defaults write com.apple.finder _FXSortFoldersFirst -bool true

# ---------- Screenshots → ~/Screenshots ----------
mkdir -p "$HOME/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Screenshots"
defaults write com.apple.screencapture type -string "png"

# ---------- Dock ----------
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0.2
defaults write com.apple.dock tilesize -int 42
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock minimize-to-application -bool true
defaults write com.apple.dock mru-spaces -bool false                    # don't reorder spaces

# ---------- Trackpad ----------
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true                            # tap to click
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# ---------- Restart affected apps ----------
for app in Finder Dock SystemUIServer; do
  killall "$app" >/dev/null 2>&1 || true
done

echo "✓ macOS defaults applied. A logout (or restart) will pick up the rest."
