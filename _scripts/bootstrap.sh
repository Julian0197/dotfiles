#!/usr/bin/env zsh
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DRY_RUN=1
FORCE=0

usage() {
  cat <<'USAGE'
Usage: ./_scripts/bootstrap.sh [--dry-run] [--force]

Default mode is dry-run. Use --force to create symlinks and backup existing targets.
USAGE
}

for arg in "$@"; do
  case "$arg" in
    --dry-run)
      DRY_RUN=1
      ;;
    --force)
      DRY_RUN=0
      FORCE=1
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $arg" >&2
      usage >&2
      exit 1
      ;;
  esac
done

backup_root="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

link_items=(
  "shell/zshrc|$HOME/.zshrc"
  "shell/zprofile|$HOME/.zprofile"
  "shell/zshenv|$HOME/.zshenv"
  "config/starship.toml|$HOME/.config/starship.toml"
  "config/kaku/kaku.lua|$HOME/.config/kaku/kaku.lua"
  "config/kaku/assistant.toml|$HOME/.config/kaku/assistant.toml"
  "editors/vscode/settings.json|$HOME/Library/Application Support/Code/User/settings.json"
  "editors/vscode/keybindings.json|$HOME/Library/Application Support/Code/User/keybindings.json"
  "editors/cursor/settings.json|$HOME/Library/Application Support/Cursor/User/settings.json"
  "editors/cursor/keybindings.json|$HOME/Library/Application Support/Cursor/User/keybindings.json"
)

is_same_link() {
  local src="$1"
  local dest="$2"
  [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]
}

backup_target() {
  local dest="$1"
  local rel="${dest#$HOME/}"
  local backup="$backup_root/$rel"
  mkdir -p "$(dirname "$backup")"
  mv "$dest" "$backup"
  echo "Backed up $dest -> $backup"
}

link_one() {
  local rel_src="$1"
  local dest="$2"
  local src="$REPO_ROOT/$rel_src"

  if [[ ! -e "$src" ]]; then
    echo "Missing source: $src" >&2
    return 1
  fi

  if is_same_link "$src" "$dest"; then
    echo "OK $dest -> $src"
    return 0
  fi

  if (( DRY_RUN )); then
    echo "[dry-run] link $dest -> $src"
    if [[ -e "$dest" || -L "$dest" ]]; then
      echo "[dry-run] existing target would be backed up: $dest"
    fi
    return 0
  fi

  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" || -L "$dest" ]]; then
    if (( ! FORCE )); then
      echo "Skip existing target without --force: $dest" >&2
      return 1
    fi
    backup_target "$dest"
  fi

  ln -s "$src" "$dest"
  echo "Linked $dest -> $src"
}

for item in "${link_items[@]}"; do
  rel_src="${item%%|*}"
  dest="${item#*|}"
  link_one "$rel_src" "$dest"
done

if (( DRY_RUN )); then
  echo "Dry-run only. Re-run with --force to apply."
fi
