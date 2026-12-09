#!/usr/bin/env zsh
# Compiler and build flags for shells that a build starts from.
#
# The list of environment variables stays exported, so a non-interactive shell
# inherits the values from the login shell that started it.

# Uses the CachyOS build flags from `makepkg.conf` when that file is present.
# The file is bash syntax, so a bash process reads it.
if [[ -r /etc/os-release && -r /etc/makepkg.conf ]] && command grep -q '^ID=cachyos' /etc/os-release; then
  typeset -a makepkg_flags
  makepkg_flags=(${(f)"$(bash -c 'source /etc/makepkg.conf; printf "%s\n" "$CFLAGS" "$CXXFLAGS" "$LDFLAGS" "$LTOFLAGS" "$MAKEFLAGS" "$NINJAFLAGS" "$DEBUGFLAGS" "$DEBUG_CXXFLAGS"')"})

  export CFLAGS="${makepkg_flags[1]}"
  export CXXFLAGS="${makepkg_flags[2]}"
  export LDFLAGS="${makepkg_flags[3]}"
  export LTOFLAGS="${makepkg_flags[4]}"
  export MAKEFLAGS="${makepkg_flags[5]}"
  export NINJAFLAGS="${makepkg_flags[6]}"
  export DEBUGFLAGS="${makepkg_flags[7]}"
  export DEBUG_CXXFLAGS="${makepkg_flags[8]}"

  unset makepkg_flags

# Uses Homebrew's OpenSSL on a host that Homebrew serves.
# It reads `$HOMEBREW_PREFIX` instead of `brew --prefix`, because that call
# costs about 320 ms on each shell.
# @see: https://mise.jdx.dev/lang/python.html#troubleshooting-errors-with-homebrew
elif [[ -n $HOMEBREW_PREFIX && -d $HOMEBREW_PREFIX/opt/openssl ]]; then
  typeset openssl_include=$HOMEBREW_PREFIX/opt/openssl/include
  typeset openssl_lib=$HOMEBREW_PREFIX/opt/openssl/lib

  # Adds the path to a flag that is already set, and sets the flag when it is
  # empty. It skips the path when the flag already points at an OpenSSL of that
  # Homebrew, in the plain or the versioned spelling.
  [[ $CFLAGS == *-I$HOMEBREW_PREFIX/opt/openssl* ]] || export CFLAGS="${CFLAGS:+$CFLAGS }-I$openssl_include"
  [[ $CXXFLAGS == *-I$HOMEBREW_PREFIX/opt/openssl* ]] || export CXXFLAGS="${CXXFLAGS:+$CXXFLAGS }-I$openssl_include"
  [[ $LDFLAGS == *-L$HOMEBREW_PREFIX/opt/openssl* ]] || export LDFLAGS="${LDFLAGS:+$LDFLAGS }-L$openssl_lib"

  unset openssl_include openssl_lib
fi
