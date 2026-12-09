#!/usr/bin/env zsh
# Sends ssh commands on WSL to the Windows binaries.
# @see: https://learn.microsoft.com/en-us/windows/wsl/filesystems#run-linux-tools-from-a-windows-command-line
if [[ -n $WSL_DISTRO_NAME ]]; then
  alias ssh='ssh.exe'
  alias ssh-add='ssh-add.exe'
fi
