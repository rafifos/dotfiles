#!/usr/bin/env zsh
# Handy alias to automagically switch to a temporary folder.
alias mktempd='cd $(mktemp -d)'

# `cp`, `mv` and `dot` are abbreviations in `30-abbr`, so the history keeps the
# full command. This file holds the names that must stay an alias.

# Enable colorized long listing with human-readable size- and ISO-8601 date formats.
# The time style is inherited from the TIME_STYLE environment variable.
alias ll='ls -l'
alias l='ls'

# Print permission bits in octal (%a) and file type in human readable form (%A)
# and quote file name with dereference for symbolic links (%N).
alias lsp='command stat -c "%A %a %N"'

# Shortcuts for projects.
# TODO: `dotfiles` points to the path that was in use before chezmoi.
alias dotfiles='cd $HOME/.dotfiles'
alias wd='cd $HOME/WorkDir'
