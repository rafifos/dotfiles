#!/usr/bin/env zsh
# Python build flags. A value here is cheap, so it stays in the env phase.
# The compiler flags are in `login.zsh`, because their detection costs more.
# @see: https://github.com/pyenv/pyenv/tree/master/plugins/python-build#building-for-maximum-performance
export PYTHON_BUILD_FREE_THREADING=1
export PYTHON_CONFIGURE_OPTS='--enable-optimizations --with-lto'
export PYTHON_CFLAGS='-march=native -mtune=native'
