#!/usr/bin/env zsh
# Initializes the Starship prompt.
# @see: https://starship.rs/guide/#step-2-set-up-your-shell-to-use-starship
_cached_eval starship init zsh

# Generates the Starship completions when the cache is absent.
_cached_comp starship starship completions zsh
