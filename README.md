# dotfiles

Machine-local dotfiles for this Mac

The repo uses a two-layer model:

- tracked files are safe, repeatable configuration and install scripts;
- `local/` is ignored and reserved for private overlays, machine-specific paths, credentials, tokens, session data, and browser profile data.

## Layout

- `Brewfile` - current Homebrew taps, formula leaves, and casks.
- `shell/` - zsh startup files.
- `config/` - Starship and Kaku config.
- `git/` - safe Git defaults and global ignore.
- `editors/` - VSCode and Cursor settings, keybindings, and extension lists.
- `codex/` - safe Codex templates and shared agent instruction text.
- `browsers/` - browser extension inventory only, not profile data.
- `macos/defaults.sh` - optional macOS defaults, never run by bootstrap.
- `_scripts/` - install and restore helpers.

## Bootstrap

Preview symlinks without changing `$HOME`:

```sh
./_scripts/bootstrap.sh
```

Apply symlinks, backing up existing files first:

```sh
./_scripts/bootstrap.sh --force
```

Install Homebrew packages:

```sh
./_scripts/install-brew.sh
```

The install script uses `brew bundle --no-upgrade`, so it installs missing entries without turning setup into a full upgrade run.

Install editor extensions:

```sh
./_scripts/install-editors.sh all
```

Apply safe Git defaults:

```sh
./_scripts/setup-gitconfig.sh
```

Preview macOS defaults:

```sh
./_scripts/apply-macos-defaults.sh --dry-run
```

## Private Overlay

Use `local/` for machine-private files. Suggested examples:

```text
local/gitconfig.local
local/codex/config.toml
local/codex/hooks.json
local/kaku/assistant.toml
```

Keep auth files, session logs, histories, browser profiles, private keys, and crash reporter ids out of git.
