#!/usr/bin/env zsh
# Prepends the uutils versions of the core utilities to the PATH on macOS.
# This runs in the login phase because `brew --prefix` costs about 320 ms, and
# an interactive or script shell must not pay that cost.
# @see: https://formulae.brew.sh/formula/uutils-coreutils
# @see: https://formulae.brew.sh/formula/uutils-findutils
# @see: https://formulae.brew.sh/formula/uutils-diffutils
if [[ $OSTYPE == darwin* ]] && (($+commands[brew])); then
  for uutils_prefix in $(brew --prefix uutils-coreutils uutils-findutils uutils-diffutils); do
    if [[ -d $uutils_prefix/libexec/uubin ]]; then
      path=($uutils_prefix/libexec/uubin $path)
    fi
  done

  unset uutils_prefix
fi
