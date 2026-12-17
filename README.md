# Dotfiles

Opinionated configs for WezTerm, zsh, tmux, and Neovim across macOS and Linux (plus [AeroSpace](https://github.com/nikitabobko/AeroSpace) on macOS).

## Quickstart (fresh machine)

```bash
git clone git@github.com:isaiah-harville/.config.git ~/.config
cd ~/.config
./setup.sh            # auto-detects macOS or Linux
# DOTFILES_OS=linux ./setup.sh   # force a specific OS, useful in containers
```

## Quickstart (existing `~/.config` already populated)

```bash
git clone git@github.com:isaiah-harville/.config.git ~/dotfiles
cd ~/dotfiles
./scripts/bootstrap-into-config.sh
cd ~/.config
./setup.sh
```

`bootstrap-into-config.sh` merges your repo into the existing `~/.config` and keeps backups for overwritten files using a timestamped suffix like `.pre-dotfiles.YYYYMMDDHHMMSS`.

## Optional flags

- Include git metadata during bootstrap merge:

```bash
DOTFILES_INCLUDE_GIT=1 ./scripts/bootstrap-into-config.sh
```

## What the setup does

- Symlinks configs from the repo into `~/.config` and key dotfiles like `~/.zshrc`, `~/.vimrc`, and `~/.tmux.conf`.
- Backs up conflicting destinations before replacing links.
- Installs shared tooling: Vim Plug and Starship. Zinit and its plugins are cloned by `.zshrc` the first time zsh starts.
- On Ubuntu, installs common CLI packages.

## Script layout

- `setup.sh` – entrypoint: links configs, installs shared tools, then runs the step for the detected OS.
- `scripts/bootstrap-into-config.sh` – merge a clone into an existing `~/.config` safely.
- `scripts/common.sh` – helpers for linking and shared installs.
- `macos/startup.sh` – optional macOS defaults; gated behind `APPLY_MACOS_DEFAULTS=1`.
