#!/usr/bin/env zsh
# Points SSH-based signing at the 1Password agent when the shell has none.
#
# The variable is set only when it is empty, so an agent from the system session
# keeps precedence. The `-S` test skips a path with no socket.
#
# For `ssh` and for git commit signing, `~/.ssh/config` already selects the same
# agent with `IdentityAgent`. This variable covers the tools that use the agent
# socket directly, for example `ssh-add -l`.
#
# On Linux, `~/.config/environment.d/10-1password.conf` gives the same value to
# the desktop applications, because they do not read a shell startup file.
if [[ -z $SSH_AUTH_SOCK ]]; then
  typeset -a agent_sockets=(
    $HOME/.1password/agent.sock
    "$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
  )
  typeset agent_socket

  # Quote the expansion: `SH_WORD_SPLIT` from `00-core` splits an array element
  # that contains a space, and the macOS socket path has three.
  for agent_socket in "${agent_sockets[@]}"; do
    if [[ -S $agent_socket ]]; then
      export SSH_AUTH_SOCK="$agent_socket"
      break
    fi
  done
fi
