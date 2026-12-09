#!/usr/bin/env zsh
# Initializes the grc colorizers when Homebrew supplies grc.
# It reads `$HOMEBREW_PREFIX` instead of `brew --prefix`, because that call
# costs about 20 ms on each interactive shell.
# @see: https://github.com/garabik/grc
typeset grc_config=${HOMEBREW_PREFIX}/etc/grc.zsh

[[ -f $grc_config ]] && source $grc_config

unset grc_config
