# MacBook Pro Developer Setup

Opinionated, mostly-automated setup for a new macOS machine targeted at a
web developer who lives in **Cursor**, is starting to use **Claude Code**, and
prefers **iTerm2 + zsh** over the stock Terminal.

Almost everything is installed via **Homebrew** so it can be reproduced or
updated easily.

---

## What this gets you

- Xcode Command Line Tools + Homebrew (Apple Silicon aware)
- iTerm2, Cursor, and a curated set of GUI apps (Raycast, Rectangle,
  1Password, Notion, Slack, Discord, Spotify, Zoom, Docker Desktop, Chrome,
  Firefox)
- Zsh + [Oh My Zsh](https://ohmyz.sh/) + [Starship](https://starship.rs/)
  prompt with a couple of QoL plugins
- Developer fonts: **JetBrains Mono Nerd Font**, **Hack Nerd Font**,
  **Cascadia Code**
- Node.js via **nvm** (latest LTS), plus `pnpm` and `yarn`
- **Rust** via `rustup` (so you can start learning)
- Sensible Git config, a global `.gitignore`, `gh` CLI, an SSH key for
  GitHub, and SSH-based commit signing
- **Claude Code** CLI, and the `cursor` shell command for opening files
  from the terminal
- A handful of macOS defaults tweaks (Finder, Dock, screenshots, trackpad)

---

## Run order

The `bootstrap.sh` script runs each numbered script in `scripts/` in order.
You can also run them individually if you want to inspect/skip steps.

> **Recommended:** read each script before running it. Setup scripts that
> ask for `sudo` or modify your `~/.zshrc` deserve a quick eyeball.

```bash
git clone https://github.com/<you>/macbook-setup.git ~/macbook-setup
cd ~/macbook-setup
./bootstrap.sh             # everything
# or, à la carte:
./scripts/02-homebrew.sh
./scripts/03-zsh.sh
# ...etc
```

| # | Script | What it does |
|---|--------|--------------|
| 01 | `01-xcode-clt.sh` | Installs Xcode Command Line Tools |
| 02 | `02-homebrew.sh` | Installs Homebrew, then runs `brew bundle` against the `Brewfile` |
| 03 | `03-zsh.sh` | Installs Oh My Zsh, Starship, plugins, drops in `dotfiles/.zshrc` and `starship.toml` |
| 04 | `04-iterm2.sh` | Prints iTerm2 setup notes (font, color preset, shell integration) |
| 05 | `05-node.sh` | Installs nvm, latest LTS Node, then `pnpm` and `yarn` |
| 06 | `06-rust.sh` | Installs `rustup` + stable toolchain |
| 07 | `07-git.sh` | Configures git name/email/defaults and a global `.gitignore` |
| 08 | `08-ssh-github.sh` | Generates an ed25519 SSH key, runs `gh auth login`, configures SSH commit signing |
| 09 | `09-cursor-claude.sh` | Installs the `cursor` CLI shim and the `@anthropic-ai/claude-code` npm package |
| 10 | `10-macos-defaults.sh` | Tweaks Finder, Dock, screenshots folder, tap-to-click |

---

## Recommended Cursor extensions

Cursor inherits the VSCode marketplace, so anything from there works. Once
Cursor is installed, install these from inside the app (`Cmd+Shift+X`):

- **rust-analyzer** — Rust LSP (autocomplete, inline types, refactors)
- **Even Better TOML** — TOML syntax for `Cargo.toml` etc.
- **crates** — inline latest-version hints in `Cargo.toml`
- **ESLint** + **Prettier** — JS/TS linting and formatting
- **GitLens** — richer git blame / history
- **Error Lens** — surfaces diagnostics inline next to the code

You can also install them from the terminal once the `cursor` CLI is wired
up by `09-cursor-claude.sh`:

```bash
cursor --install-extension rust-lang.rust-analyzer
cursor --install-extension tamasfe.even-better-toml
cursor --install-extension serayuzgur.crates
cursor --install-extension dbaeumer.vscode-eslint
cursor --install-extension esbenp.prettier-vscode
cursor --install-extension eamodio.gitlens
cursor --install-extension usernamehw.errorlens
```

---

## Manual steps (the boring stuff Apple won’t let you automate)

These need to happen by hand at some point:

1. **Sign in to iCloud** during the macOS welcome flow.
2. **App Store sign in.** A few apps still ship through the App Store; sign
   in once so installs work later.
3. **iTerm2 → Make Default Term.** Open iTerm2 once, then
   *iTerm2 → Make iTerm2 Default Term*. Also enable
   *Preferences → General → Selection → "Applications in terminal may
   access clipboard"*.
4. **Set the iTerm2 font** to `JetBrainsMono Nerd Font` (or Hack/Cascadia)
   so Starship’s glyphs render. See `scripts/04-iterm2.sh`.
5. **Cursor → sign in / restore settings sync.**
6. **Claude Code:** the first time you run `claude`, it will prompt for
   API key / login.
7. **1Password:** unlock it once so the browser/CLI integrations work.
8. **Raycast:** disable Spotlight’s `⌘Space` in *System Settings → Keyboard
   Shortcuts → Spotlight*, then assign `⌘Space` to Raycast.
9. **GitHub SSH key:** confirm the new key shows up at
   <https://github.com/settings/keys> after `08-ssh-github.sh` runs.

---

## Repo layout

```
macbook-setup/
├── README.md
├── bootstrap.sh
├── Brewfile
├── scripts/
│   ├── 01-xcode-clt.sh
│   ├── 02-homebrew.sh
│   ├── 03-zsh.sh
│   ├── 04-iterm2.sh
│   ├── 05-node.sh
│   ├── 06-rust.sh
│   ├── 07-git.sh
│   ├── 08-ssh-github.sh
│   ├── 09-cursor-claude.sh
│   └── 10-macos-defaults.sh
├── dotfiles/
│   ├── .zshrc
│   ├── starship.toml
│   └── .gitignore_global
└── cursor-rules-starter/
    └── AGENTS.md
```

---

## After setup

- Open a fresh iTerm2 tab. You should see the Starship prompt with
  language/git context.
- `node -v && pnpm -v && yarn -v` should all work.
- `rustc --version` should work.
- `gh auth status` should show you authenticated against github.com.
- `git commit -S -m "test"` should produce a signed commit (look for
  *Verified* on the GitHub PR).
- `cursor .` from any project directory should open it in Cursor.
- `claude` should launch Claude Code.

---

## Updating later

```bash
brew update && brew upgrade && brew bundle --file=~/macbook-setup/Brewfile
nvm install --lts --reinstall-packages-from=current
rustup update
```
