#!/usr/bin/env zsh
# Standardizes GnuPG home location.
export GNUPGHOME=${XDG_CONFIG_HOME:-${HOME}/.config}/gnupg

# Sets the correct TTY for pinentry.
# @see: https://wiki.archlinux.org/title/GnuPG#Configure_pinentry_to_use_the_correct_TTY
export GPG_TTY=$(tty)
