# Brewfile — declarative list of everything Homebrew should install.
# Run with: brew bundle --file=./Brewfile
# (Script 02-homebrew.sh does this for you.)

# ---------- Taps ----------
tap "homebrew/bundle"
tap "homebrew/cask-fonts"

# ---------- Core CLI tools ----------
brew "git"
brew "gh"          # GitHub CLI
brew "jq"
brew "wget"
brew "tree"
brew "htop"
brew "tldr"
brew "coreutils"   # GNU utils (gdate, gsed, etc.) — handy on macOS
brew "openssh"     # newer than Apple's bundled openssh, supports modern signing

# ---------- Shell + prompt ----------
brew "zsh"
brew "starship"
brew "zsh-autosuggestions"
brew "zsh-syntax-highlighting"

# ---------- Languages / runtimes ----------
# Node is managed via nvm (see scripts/05-node.sh) — nvm itself is installed
# from its own installer rather than brew so version bumps are easier.
# Rust is installed via rustup (see scripts/06-rust.sh).

# ---------- Cloud ----------
brew "awscli"

# ---------- Terminal & editors ----------
cask "iterm2"
cask "cursor"

# ---------- Browsers ----------
cask "google-chrome"
cask "firefox"
# Safari is built in.

# ---------- Productivity / utilities ----------
cask "raycast"
cask "rectangle"
cask "1password"
cask "1password-cli"
cask "notion"
cask "slack"
cask "discord"
cask "spotify"
cask "zoom"

# ---------- Containers ----------
cask "docker"      # Docker Desktop

# ---------- Fonts ----------
cask "font-jetbrains-mono-nerd-font"
cask "font-hack-nerd-font"
cask "font-cascadia-code"
