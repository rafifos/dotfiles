# Prints one Magic Conch answer for each login shell, which is the moment a
# terminal window opens. A nested shell, a non-login shell and a shell without
# a terminal stay quiet, so a script never prints a quote.
#
# The `init` role runs after the `functions` role of this module, so
# `magic_conch_shell` is already defined here.
if [[ -o login && -t 1 ]]; then
  magic_conch_shell
fi
