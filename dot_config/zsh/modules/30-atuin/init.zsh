#!/usr/bin/env zsh
# Initializes the atuin shell integration.
# @see: https://docs.atuin.sh/guide/installation#advanced-installation
_cached_eval atuin init zsh

# Generates the atuin completions when the cache is absent.
_cached_comp atuin atuin gen-completions --shell zsh
