#!/usr/bin/env zsh
# Pass options by default to...
# - only display ANSI "color" escape sequences in "raw" form (`-R`, `--RAW-CONTROL-CHARS`)
# - automatically exit if the entire file can be displayed on the first screen (`-F`, `--quit-if-one-screen`)
# - disable sending the termcap (de)initialization strings to the terminal to avoid unnecessary operations like
#   clearing the screen (`-X`, `--no-init`)
# - chop long lines instead of wrapping them (`-S`, `--chop-long-lines`)
# - use two tab stops (`-x2`, `--tabs=n`)
# - quit instead of interrupting on `CTRL+C` (`--quit-on-intr`)
export LESS='-RFXSx2 --quit-on-intr'

# Uses `less` as the default pager. It reads its options from `$LESS`.
export PAGER='less --RAW-CONTROL-CHARS --quit-if-one-screen --no-init --quit-on-intr --chop-long-lines'

# Set's the charset to UTF-8.
export LESSCHARSET=utf-8

# Set the terminfo variables of the "termcap" compatibility application interface.
# Provides colored output for the `man` command.
#
# Escape Sequences Comparison Table
# ==================================
# termcap  terminfo  function
# -------  --------  --------
# ks       smkx      Send commands via keypad
# ke       rmkx      Send digits via keypad
# vb       flash     Emit visual bell
# mb       blink     Start blink
# md       bold      Start bold
# me       sgr0      Turn off bold, blink and underline
# so       smso      Start standout (reverse video)
# se       rmso      Stop standout
# us       smul      Start underline
# ue       rmul      Stop underline
#
# @see: https://www.gnu.org/software/less
# @see: terminfo(5)
export LESS_TERMCAP_mb=$'\e[01;34m'
export LESS_TERMCAP_md=$'\e[01;34m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_so=$'\e[01;30m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_us=$'\e[01;34m'
export LESS_TERMCAP_ue=$'\e[0m'
