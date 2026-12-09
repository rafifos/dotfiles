#!/usr/bin/env zsh
# Activates the mise shell integration.
# @see: https://mise.jdx.dev/getting-started.html#activate-mise
#
# This code does not use `_cached_eval`. The output contains a complete `PATH`
# export, and a cached copy would put the `PATH` of an older shell in place.
eval "$(mise activate zsh)"
