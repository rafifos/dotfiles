#!/usr/bin/env zsh
# Starts gpg-agent when it is not running.
# This runs in the login phase because `gpgconf --launch` costs about 300 ms,
# and an interactive or script shell must not pay that cost.
gpgconf --launch gpg-agent
