#!/usr/bin/env zsh
# Rebuilds the bat cache when the cache directory is absent.
if [[ ! -d ${XDG_CACHE_HOME:-$HOME/.cache}/bat ]]; then
  bat cache --build
fi
