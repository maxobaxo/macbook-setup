#!/usr/bin/env bash
# 04-iterm2.sh — iTerm2 isn't very scriptable, so this just prints the
# manual tweaks you should make once.

cat <<'EOF'
==> iTerm2 setup notes

iTerm2 was installed by Homebrew. Open it once, then:

  1. iTerm2 → Make iTerm2 Default Term
  2. Settings → Profiles → Default → Text:
       Font: JetBrainsMono Nerd Font, 14pt
       (Hack Nerd Font and Cascadia Code are also installed if you prefer.)
  3. Settings → Profiles → Default → Colors:
       Color Presets… → Tango Dark (or import another preset you like)
  4. Settings → General → Selection:
       ✅ Applications in terminal may access clipboard
  5. Settings → Profiles → Default → Keys → Key Mappings → Presets…
       → Natural Text Editing
       (so ⌥← / ⌥→ jump words like every other macOS app)
  6. Install iTerm2 shell integration (optional but nice):
       iTerm2 → Install Shell Integration

That's it — close and reopen for the font change to take effect.
EOF
