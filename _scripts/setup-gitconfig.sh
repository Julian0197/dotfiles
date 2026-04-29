#!/usr/bin/env zsh
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
LOCAL_GITCONFIG="$REPO_ROOT/local/gitconfig.local"

git config --global filter.lfs.process "git-lfs filter-process"
git config --global filter.lfs.required true
git config --global filter.lfs.clean "git-lfs clean -- %f"
git config --global filter.lfs.smudge "git-lfs smudge -- %f"
git config --global init.defaultBranch master
git config --global safe.directory "*"
git config --global core.excludesfile "$REPO_ROOT/git/gitignore_global"

if [[ -f "$LOCAL_GITCONFIG" ]]; then
  git config --global include.path "$LOCAL_GITCONFIG"
  echo "Included private Git config: $LOCAL_GITCONFIG"
else
  cat <<EOF
Safe Git defaults applied.

Create $LOCAL_GITCONFIG for private identity:

[user]
  name = Your Name
  email = you@example.com
EOF
fi
