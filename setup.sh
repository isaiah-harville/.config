#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/scripts/common.sh"

install_linux_packages() {
  if ! is_ubuntu; then
    log "Non-Ubuntu Linux detected; skipping apt installs"
    return
  fi

  if ! have_cmd apt-get; then
    warn "apt-get not found; skipping package installs"
    return
  fi

  if ! run_as_root apt-get update; then
    warn "Unable to update apt cache; skipping package installs"
    return
  fi

  run_as_root apt-get install -y fzf ripgrep xclip wl-clipboard || warn "Failed to install CLI packages"
}

apply_macos_defaults() {
  local defaults_script="$DOTFILES_ROOT/macos/startup.sh"
  if ! flag_enabled "${APPLY_MACOS_DEFAULTS:-0}"; then
    log "Skipping macOS defaults (set APPLY_MACOS_DEFAULTS=1 to run $defaults_script)"
    return
  fi

  log "Applying macOS defaults..."
  "$defaults_script"
}

case "${DOTFILES_OS:-$(uname -s)}" in
  Darwin|darwin|mac|macos|Mac|MacOS) os=macos label=macOS os_step=apply_macos_defaults ;;
  Linux|linux|ubuntu|Ubuntu|debian|Debian) os=linux label=Linux os_step=install_linux_packages ;;
  *)
    echo "[dotfiles] Unsupported or missing OS. Set DOTFILES_OS=macos or DOTFILES_OS=linux." >&2
    exit 1
    ;;
esac

log "Using $os setup"
log "Running $label setup"
link_core_configs
install_shared_tools
"$os_step"
log "$label setup complete"
