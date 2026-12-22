#!/usr/bin/env bash
# Curated macOS defaults, adapted from mathiasbynens/dotfiles.
# Opt-in catalog: without --apply this only prints the commands.
# Review before running: ./defaults.sh --apply
set -euo pipefail

APPLY=0
[[ "${1:-}" == "--apply" ]] && APPLY=1

run() {
  if (( APPLY )); then
    "$@"
  else
    printf '%q ' "$@"
    printf '\n'
  fi
}

# Finder: show all filename extensions and keep folders on top.
run defaults write NSGlobalDomain AppleShowAllExtensions -bool true
run defaults write com.apple.finder _FXSortFoldersFirst -bool true

# Disable automatic text substitutions in every app.
run defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
run defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
run defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false
run defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
run defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false

# Keep .DS_Store off network and USB volumes (takes effect after restart).
run defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
run defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# Let key repeat work instead of the press-and-hold accent popup.
run defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

if (( APPLY )); then
  killall Finder 2>/dev/null || true
  echo "Applied macOS defaults."
else
  echo "Dry run only. Re-run with --apply to write these defaults."
fi
