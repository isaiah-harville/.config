export EDITOR="nvim"
export VISUAL="$EDITOR"

# PATH: entries are only added if the directory exists (the (N-/) qualifier),
# so the same file works on macOS and Linux. Duplicates are dropped.
typeset -U path
path=(
  $HOME/.local/bin(N-/)
  $HOME/.cargo/bin(N-/)
  $HOME/.docker/bin(N-/)
  /usr/local/go/bin(N-/)          # Go tarball install (Linux)
  /opt/homebrew/bin(N-/)          # Homebrew (Apple Silicon)
  /opt/local/bin(N-/) /opt/local/sbin(N-/)  # MacPorts
  /usr/local/bin(N-/)
  $path
)

# fzf
export FZF_DEFAULT_OPTS='--height 40% --tmux bottom --layout reverse --border top'

# bun
export BUN_INSTALL="$HOME/.bun"
path=($BUN_INSTALL/bin(N-/) $path)

# docker
export DOCKER_BUILDKIT=1
export COMPOSE_DOCKER_CLI_BUILD=1
export BUILDX_BAKE_ENTITLEMENTS_FS=0
path=($HOME/.devcontainers/bin(N-/) $path)

# Aliases
[ -r "$HOME/.config/zsh/aliases.zsh" ] && source "$HOME/.config/zsh/aliases.zsh"

# Starship
eval "$(starship init zsh)"

# Helper functions
tree() {  # run tree command with config
  local ignore=$(paste -d\| -s ~/.treeignore)
  command tree -I "$ignore" --prune "$@"
}

tmux-kill-detached() {  # kill all detached tmux sessions
  tmux list-sessions -F '#{session_name} #{session_attached}' 2>/dev/null |
    awk '$2 == 0 {print $1}' |
    while read -r s; do
      [ -n "$s" ] && tmux kill-session -t "$s"
    done
}

# Zinit
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-syntax-highlighting
zinit light MichaelAquilina/zsh-you-should-use

zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

autoload -Uz compinit && compinit

# bun completions
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

# NVM
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# SSH agent stuff
if [ -z "$SSH_AUTH_SOCK" ]; then
   RUNNING_AGENT="`ps -ax | grep 'ssh-agent -s' | grep -v grep | wc -l | tr -d '[:space:]'`"
   if [ "$RUNNING_AGENT" = "0" ]; then
        ssh-agent -s &> $HOME/.ssh/ssh-agent
   fi
   eval `cat $HOME/.ssh/ssh-agent` > /dev/null
   ssh-add 2> /dev/null
fi

if [[ "$OSTYPE" == darwin* ]] && [ -d "$HOME/.ssh" ]; then
  for key in "$HOME"/.ssh/*; do
    [ -f "$key" ] || continue
    case "$key" in
      *.pub|*/config|*/known_hosts*|*/authorized_keys) continue ;;
    esac
    head -c 40 "$key" 2>/dev/null | grep -q "PRIVATE KEY" || continue
    ssh-add --apple-use-keychain "$key" 2>/dev/null
  done
fi


#### END OF VERSIONED CONFIG
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# bun completions
[ -s "/Users/iharville/.bun/_bun" ] && source "/Users/iharville/.bun/_bun"
