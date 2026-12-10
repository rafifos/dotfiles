#!/usr/bin/env zsh
# The abbreviations, the equivalent of `abbr` in the fish shell.
#
# `-S` is the session scope: chezmoi owns this list, so `abbr` never writes to
# the user abbreviations file and the file never drifts from the repository.
# The type is regular, which expands at the start of the line and after
# `sudo `, and that matches the fish `abbr -a -g` that this file replaces.
#
# `--force` is necessary, because `abbr` refuses a name that is also a command
# name, and `--quieter` keeps the shell startup silent.
#
# `abbr` comes from `olets/zsh-abbr`, which `.zimrc` installs. Without it, the
# module stops early and the aliases in `10-coreutils` do the work instead.

if (($+functions[abbr])); then
  # A copy is destructive, so `-i` asks first and `-v` shows the file name.
  #
  # On Linux, `--reflink=auto` keeps a Btrfs or XFS copy instant when the file
  # system can do it, and `--sparse=always` keeps the holes of a zero-filled
  # file. The macOS `cp` has no such options.
  if [[ $OSTYPE == linux* ]]; then
    abbr -S --force --quieter cp="cp -vi --reflink=auto --sparse=always"
  else
    abbr -S --force --quieter cp="cp -vi"
  fi

  abbr -S --force --quieter mv="mv -vi"

  # `rip --inspect` prints the file it sends to the graveyard. The expansion
  # names the command, so typing `rip` still runs the real binary.
  abbr -S --force --quieter rip="rip --inspect"

  # The full path stays in the history, which is the reason to use an
  # abbreviation here and not an alias.
  abbr -S --force --quieter dot="cd ~/.local/share/chezmoi"

  abbr -S --force --quieter download="http --follow --download"
fi
