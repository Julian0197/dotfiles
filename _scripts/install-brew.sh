#!/usr/bin/env zsh
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is not installed or not on PATH." >&2
  exit 1
fi

brew bundle --no-upgrade --file "$REPO_ROOT/Brewfile"
