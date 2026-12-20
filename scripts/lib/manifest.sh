#!/usr/bin/env bash
# Link manifest: the single source of truth for scripts/deploy and scripts/doctor.
# Each LINKS entry is "repo-relative-source|home-relative-target".
# Sourced by bash scripts; do not execute directly.

# shellcheck disable=SC2034
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

# shellcheck disable=SC2034
LINKS=(
  # Shells (shell/ is the active layer; top-level zsh/ and nushell/ are legacy)
  "shell/zsh/.zshrc|.zshrc"
  "shell/zsh/.zprofile|.zprofile"
  "bash/.bashrc|.bashrc"
  # Nushell: file-level links only. ~/.config/nushell must stay a REAL directory
  # because nushell writes runtime history (history.sqlite3*) next to its config.
  "shell/nushell/config.nu|.config/nushell/config.nu"
  "shell/nushell/env.nu|.config/nushell/env.nu"

  # Home dotfiles
  "git/.gitconfig|.gitconfig"
  "docker/kind-config.yaml|.config/kind/config.yaml"
  "tmux/.tmux.conf|.tmux.conf"
  "aerospace/.aerospace.toml|.aerospace.toml"
  "rift/config.toml|.config/rift/config.toml"
  "surfingkeys/.surfingkeys.js|.surfingkeys.js"
  ".prettierrc|.prettierrc"
  ".hushlogin|.hushlogin"
  "launchd/com.dan.ollama-flash-attention.plist|Library/LaunchAgents/com.dan.ollama-flash-attention.plist"

  # ~/.config single files
  "starship/.config/starship.toml|.config/starship.toml"
  "sketchybar/.config/sketchybar|.config/sketchybar"
  "fish/config.fish|.config/fish/config.fish"
  "qutebrowser/config.py|.config/qutebrowser/config.py"

  # ~/.config directories
  "bat/.config/bat|.config/bat"
  "btop/.config/btop|.config/btop"
  "epr/.config/epr|.config/epr"
  "gh/.config/gh|.config/gh"
  "ghostty/.config/ghostty|.config/ghostty"
  "goose/.config/goose|.config/goose"
  "iterm2/.config/iterm2|.config/iterm2"
  "karabiner/.config/karabiner|.config/karabiner"
  "kitty/.config/kitty|.config/kitty"
  "mozilla/.config/mozilla|.config/mozilla"
  "mpv/.config/mpv|.config/mpv"
  "nvim/.config/nvim|.config/nvim"
  "raycast/.config/raycast|.config/raycast"
  "sioyek/.config/sioyek|.config/sioyek"
  "tmux/.config/tmux|.config/tmux"
  "yazi/.config/yazi|.config/yazi"
  "zellij/.config/zellij|.config/zellij"
)

# Home-relative paths that must NOT exist as symlinks anymore.
# deploy backs them up and removes them; doctor flags them if present.
# shellcheck disable=SC2034
OBSOLETE_LINKS=(
  ".p10k.zsh"       # p10k retired; starship owns the prompt, nothing sources it
  ".config/atuin"   # atuin removed from the stack; repo package no longer exists
  ".config/gtk-3.0" # empty dummy directory removed
  ".config/simple-update-notifier" # npm cache artifact removed
  ".config/alacritty"   # app uninstalled; kitty + ghostty own the terminal themes
  ".config/mini"        # nvim mini profile retired
  ".config/nchat"       # app uninstalled
  ".config/nehir"       # app uninstalled
  ".config/qBittorrent" # app uninstalled
  ".config/vis"         # editor uninstalled
  ".config/zed"         # app uninstalled
  ".config/omniwm"      # app uninstalled; AeroSpace is the WM
)
