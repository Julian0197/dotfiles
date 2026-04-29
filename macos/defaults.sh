#!/usr/bin/env zsh
set -euo pipefail

DRY_RUN=0
if [[ "${1:-}" == "--dry-run" ]]; then
  DRY_RUN=1
fi

run() {
  if (( DRY_RUN )); then
    printf '[dry-run] %q ' "$@"
    printf '\n'
  else
    "$@"
  fi
}

run defaults write com.apple.dock autohide -bool true
run defaults write com.apple.dock tilesize -int 58
run defaults write com.apple.finder FXPreferredViewStyle -string Nlsv
run defaults write com.apple.finder ShowStatusBar -bool false

if (( ! DRY_RUN )); then
  killall Dock >/dev/null 2>&1 || true
  killall Finder >/dev/null 2>&1 || true
fi
