#!/usr/bin/env bash
# 06-rust.sh — install rustup + the stable Rust toolchain.

set -euo pipefail

if command -v rustup >/dev/null 2>&1; then
  echo "✓ rustup already installed."
  rustup update stable
else
  echo "==> Installing rustup (stable toolchain, no prompts)..."
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain stable
fi

# Make cargo available in this shell.
# shellcheck disable=SC1091
[[ -f "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

echo "✓ rustc: $(rustc --version)"
echo "✓ cargo: $(cargo --version)"

# Editor + lint components most learners want immediately.
echo "==> Installing rust-analyzer, clippy, rustfmt..."
rustup component add rust-analyzer clippy rustfmt

# A couple of cargo subcommands that make the learning loop much nicer.
# `cargo-edit` adds `cargo add/rm/upgrade`, `cargo-watch` reruns on change.
# `--locked` keeps installs reproducible.
install_cargo() {
  local crate="$1"
  if cargo install --list 2>/dev/null | grep -q "^$crate "; then
    echo "  ✓ $crate already installed"
  else
    echo "  → installing $crate..."
    cargo install --locked "$crate"
  fi
}

echo "==> Installing learner-friendly cargo tools..."
install_cargo cargo-edit
install_cargo cargo-watch

cat <<'EOF'

Tips for getting started with Rust:
  - cargo new hello && cd hello && cargo run
  - cargo watch -x run        # auto-rerun on file change
  - cargo add serde --features derive
  - The Book: https://doc.rust-lang.org/book/
  - Rustlings exercises: https://github.com/rust-lang/rustlings
EOF
