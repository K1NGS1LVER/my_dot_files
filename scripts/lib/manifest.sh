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
  "shell/bash/.bashrc|.bashrc"
  # Nushell: file-level links only. ~/.config/nushell must stay a REAL directory
  # because nushell writes runtime history (history.sqlite3*) next to its config.
  "shell/nushell/config.nu|.config/nushell/config.nu"
  "shell/nushell/env.nu|.config/nushell/env.nu"

  # Home dotfiles
  "dev/git/.gitconfig|.gitconfig"
  "dev/git/.gitconfig.aliases|.gitconfig.aliases"
  "shell/readline/.inputrc|.inputrc"
  "dev/docker/kind-config.yaml|.config/kind/config.yaml"
  "terminals/tmux/.tmux.conf|.tmux.conf"
  "desktop/rift/config.toml|.config/rift/config.toml"
  "browsers/surfingkeys/.surfingkeys.js|.surfingkeys.js"
  ".prettierrc|.prettierrc"
  ".hushlogin|.hushlogin"
  "system/launchd/com.dan.ollama-flash-attention.plist|Library/LaunchAgents/com.dan.ollama-flash-attention.plist"

  # ~/.config single files
  "shell/starship/.config/starship.toml|.config/starship.toml"
  "shell/fish/config.fish|.config/fish/config.fish"
  "browsers/qutebrowser/config.py|.config/qutebrowser/config.py"

  # ~/.config directories
  "cli/bat/.config/bat|.config/bat"
  "cli/btop/.config/btop|.config/btop"
  "cli/epr/.config/epr|.config/epr"
  "dev/gh/.config/gh|.config/gh"
  "terminals/ghostty/.config/ghostty|.config/ghostty"
  "dev/goose/.config/goose|.config/goose"
  "desktop/karabiner/.config/karabiner|.config/karabiner"
  "terminals/kitty/.config/kitty|.config/kitty"
  "browsers/mozilla/.config/mozilla|.config/mozilla"
  "media/mpv/.config/mpv|.config/mpv"
  "editors/nvim/.config/nvim|.config/nvim"
  # VS Code: User dir stays a real directory (holds runtime storage); only
  # settings.json is linked. Edits made in the VS Code UI follow the symlink.
  "editors/vscode/settings.json|Library/Application Support/Code/User/settings.json"
  "desktop/raycast/.config/raycast|.config/raycast"
  "media/sioyek/.config/sioyek|.config/sioyek"
  "terminals/tmux/.config/tmux|.config/tmux"
  "cli/yazi/.config/yazi|.config/yazi"
  "terminals/zellij/.config/zellij|.config/zellij"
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
  ".config/omniwm"      # app uninstalled; Rift is the WM
  ".config/sketchybar"  # SketchyBar retired; Stats owns the menu bar
  ".config/iterm2"      # iTerm2 retired; Ghostty + Kitty are the terminals
  ".aerospace.toml"     # AeroSpace retired; Rift is the WM
  "Library/LaunchAgents/com.dan.rift.plist" # Rift manages its own git.acsandmann.rift service now
)
