#!/usr/bin/env zsh
# modules.zsh is the only file that sets which modules load and the order.
# `.zshenv` sources it for the env phase, `.zprofile` for the login phase,
# `.zshrc` for the interactive phase, and `.zlogout` for the logout phase.
# This file holds no settings of its own.
#
# Entry format: `<module>` or `<module>:<command>`
#
# See README.md for the full description.

# The loader reads this list from top to bottom. Keep the list in band order.
typeset -ga ZSH_MODULES=(
  00-core
  05-catppuccin
  10-homebrew
  10-toolchain
  10-coreutils
  10-grep
  10-less
  10-sudo
  10-wsl
  10-ssh
  10-gnupg:gpgconf
  10-wget
  10-vte
  20-editor
  20-docker:docker
  20-chezmoi:chezmoi
  20-mise:mise
  20-bat:bat
  20-delta:delta
  20-eza:eza
  20-fd:fd
  20-ripgrep:rg
  20-rip:rip
  20-ouch:ouch
  20-httpie:http
  20-npq:npq-hero
  20-rsync:rsync
  20-nala:nala
  20-rustup:rustup
  20-op:op
  30-fzf:fzf
  30-atuin:atuin
  30-zoxide:zoxide
  30-starship:starship
  30-grc:grcat
  30-mole:mo
  30-tmux:tmux
  30-zsh-autosuggestions
  80-magic-conch-shell
  90-local
)

# Roles of the env phase. `.zshenv` sources them, so they run for every shell.
# Keep these roles safe for a script: an option must not change the result.
typeset -ga ZSH_ENV_ROLES=(
  environment
  options
)

# Roles of the login phase. `.zprofile` sources them, so only a login shell
# runs them. A terminal window on macOS is a login shell.
typeset -ga ZSH_LOGIN_ROLES=(
  login
)

# Roles of the interactive phase. `.zshrc` sources them, so only an
# interactive shell runs them. The order is important.
typeset -ga ZSH_INTERACTIVE_ROLES=(
  aliases
  functions
  key_bindings
  completion
  init
)

# Roles of the logout phase. `.zlogout` sources them when a login shell exits.
typeset -ga ZSH_LOGOUT_ROLES=(
  logout
)

#;
# _zsh_source_phase()
# Sources every role of a phase, module by module, in manifest order.
# @param phase: `env`, `login`, `interactive` or `logout`
#"
function _zsh_source_phase() {
  local phase=${1:?phase required}
  local -a roles
  local entry module required role file

  case $phase in
    env) roles=($ZSH_ENV_ROLES) ;;
    login) roles=($ZSH_LOGIN_ROLES) ;;
    interactive) roles=($ZSH_INTERACTIVE_ROLES) ;;
    logout) roles=($ZSH_LOGOUT_ROLES) ;;
    *)
      print -u2 -- "zsh: unknown phase '$phase'"
      return 1
      ;;
  esac

  for entry in $ZSH_MODULES; do
    module=${entry%%:*}
    required=${entry#*:}
    [[ $required == $entry ]] && required=''

    if [[ -n $required ]] && ((! $+commands[$required])); then
      continue
    fi

    for role in $roles; do
      file=$ZDOTDIR/modules/$module/$role.zsh
      # shellcheck source=/dev/null
      [[ -r $file ]] && source $file
    done
  done

  # A module usually has no role for this phase. Do not let the result of the
  # last test become the result of the phase.
  return 0
}
