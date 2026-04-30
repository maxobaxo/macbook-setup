# ~/.zshrc — managed by macbook-setup (symlinked from dotfiles/.zshrc)

# ---------- Homebrew on PATH (Apple Silicon vs Intel) ----------
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# Local user binaries (e.g. cursor symlink from script 09).
export PATH="$HOME/.local/bin:$PATH"

# ---------- Oh My Zsh ----------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""   # we use Starship instead
plugins=(
  git
  gh
  docker
  npm
  node
  rust
  macos
  zsh-autosuggestions
  zsh-syntax-highlighting   # must be last
)
source "$ZSH/oh-my-zsh.sh"

# ---------- nvm ----------
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# ---------- Rust / cargo ----------
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# ---------- pnpm ----------
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# ---------- Aliases ----------
alias ll='ls -lah'
alias la='ls -lAh'
alias g='git'
alias gs='git status'
alias gd='git diff'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gcm='git commit -m'
alias gp='git push'
alias gpl='git pull'
alias glog='git log --oneline --graph --decorate -20'
alias c='cursor'
alias cc='claude'
alias reload='source ~/.zshrc'
alias brewup='brew update && brew upgrade && brew cleanup'

# ---------- History ----------
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS

# ---------- Editor ----------
export EDITOR="cursor --wait"
export VISUAL="$EDITOR"

# ---------- Starship prompt (must be at the bottom) ----------
eval "$(starship init zsh)"
