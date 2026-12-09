#!/usr/bin/env zsh
# Set the style of the sudo prompt, in the Catppuccin Mocha palette.
# `print -v` writes the value without a subshell, so this file starts no process.
# @see: sudo(8)
print -v SUDO_PROMPT -P "%F{$CATPPUCCIN_BASE}%K{$CATPPUCCIN_YELLOW} ! %K{$CATPPUCCIN_PEACH} sudo %f%k "
export SUDO_PROMPT
