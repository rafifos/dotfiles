#!/usr/bin/env zsh
# Handy alias to automagically switch to a temporary folder.
alias mktempd='cd $(mktemp -d)'

# Add "safety net" for basic but irreversible file system operations by using
# verbose and interactive command modes.
#
# On Linux, `--reflink=auto` keeps a Btrfs or XFS copy instant when the file
# system can do it, and `--sparse=always` keeps the holes of a zero-filled file.
# macOS `cp` has no such options.
if [[ $OSTYPE == linux* ]]; then
  alias cp='command cp -vi --reflink=auto --sparse=always'
else
  alias cp='command cp -vi'
fi
alias mv='command mv -vi'

# A shortcut to the chezmoi source directory.
alias dot='cd $HOME/.local/share/chezmoi'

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
