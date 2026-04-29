#!/usr/bin/env zsh
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="${1:-all}"

install_extensions() {
  local name="$1"
  local bin="$2"
  local list="$3"

  if [[ ! -x "$bin" ]] && ! command -v "$bin" >/dev/null 2>&1; then
    echo "Skip $name: command not found: $bin" >&2
    return 0
  fi

  while IFS= read -r extension; do
    [[ -z "$extension" || "$extension" == \#* ]] && continue
    "$bin" --install-extension "$extension"
  done < "$list"
}

case "$TARGET" in
  vscode)
    install_extensions "VSCode" "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" "$REPO_ROOT/editors/vscode/extensions.txt"
    ;;
  cursor)
    install_extensions "Cursor" "/Applications/Cursor.app/Contents/Resources/app/bin/cursor" "$REPO_ROOT/editors/cursor/extensions.txt"
    ;;
  all)
    install_extensions "VSCode" "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" "$REPO_ROOT/editors/vscode/extensions.txt"
    install_extensions "Cursor" "/Applications/Cursor.app/Contents/Resources/app/bin/cursor" "$REPO_ROOT/editors/cursor/extensions.txt"
    ;;
  *)
    echo "Usage: ./_scripts/install-editors.sh [vscode|cursor|all]" >&2
    exit 1
    ;;
esac
