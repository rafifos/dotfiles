#!/usr/bin/env zsh
# Replaces APT(8) with Nala(8), which accepts the same command line.
# @see: https://christitus.com/stop-using-apt
#
# NOTE: `sudo apt` is not wrapped, because the `sudo` alias in `10-sudo` owns
# that name. A function would stop alias expansion for `sudo <alias>`.
function apt() {
  command nala "$@"
}
