#!/usr/bin/env zsh
# Environment for every shell. This file must not print output, define an
# alias or a function, or need an interactive shell.

# XDG base directories specification.
# @see: https://wiki.archlinux.org/index.php/XDG_Base_Directory
# @see: https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html#variables
# @see: https://www.freedesktop.org/software/systemd/man/pam_systemd.html#Environment
export XDG_CACHE_HOME=${XDG_CACHE_HOME:-${HOME}/.cache}
export XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-${HOME}/.config}
export XDG_DATA_HOME=${XDG_DATA_HOME:-${HOME}/.local/share}
export XDG_RUNTIME_DIR=${XDG_RUNTIME_DIR:-${HOME}/.local/run}
export XDG_STATE_HOME=${XDG_STATE_HOME:-${HOME}/.local/state}

# Appends the user-level directories to the system-wide search paths.
export XDG_CONFIG_DIRS=${XDG_CONFIG_DIRS:-/etc/xdg}:$XDG_CONFIG_HOME
export XDG_DATA_DIRS=${XDG_DATA_DIRS:-/usr/local/share:/usr/share}:$XDG_DATA_HOME

# The path to the history file.
# @see: http://zsh.sourceforge.net/Doc/Release/Parameters.html#index-HISTFILE
export HISTFILE=$XDG_CACHE_HOME/zsh/history

# The maximum number of stored events.
# @see: http://zsh.sourceforge.net/Doc/Release/Parameters.html#index-HISTSIZE
export HISTSIZE=10240
export SAVEHIST=$HISTSIZE

# Ensures the user-level ZSH cache directory exists, so `HISTFILE` can be
# created in it.
[[ ! -d $XDG_CACHE_HOME/zsh ]] && mkdir -p $XDG_CACHE_HOME/zsh

# Set's "Portuguese (Brazil)" as the fallback language.
export LC_ALL=${LC_ALL:-pt_BR.UTF-8}

# Remove the slash, period, angle brackets, dash and underscore characters from the default list.
# This allows to move backward and forward between words include these characters or when
# trying to only delete until the next character, e.g. for paths or dash-separated words.
export WORDCHARS=${WORDCHARS//[-_.\/<>]/}

# Tie (`-T`) the `FPATH` environment variable for unique (`-U`) entries.
# Extend the ZSH function search path where user-level functions should always take precedence.
export -TU FPATH fpath
fpath=($HOME/.local/functions $XDG_DATA_HOME/zsh/site-functions $fpath)

# Tie (`-T`) the `PATH` environment variable for unique (`-U`) entries.
# Extend the executable search path where user-level applications should always take precedence.
export -TU PATH path
path=($HOME/.local/bin $path)
