#!/usr/bin/env zsh
# Makes Homebrew and Linuxbrew available to the shell.
test -d $HOME/.linuxbrew && eval "$($HOME/.linuxbrew/bin/brew shellenv)"
test -d /home/linuxbrew/.linuxbrew && eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
test -d /opt/homebrew && eval "$(/opt/homebrew/bin/brew shellenv)"

# Disables automatic updates for Homebrew casks.
export HOMEBREW_NO_UPGRADE_AUTO_UPDATES_CASKS=1
