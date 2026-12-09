#!/usr/bin/env zsh
#;
# diff()
# Compares files line by line and suggests `delta` as a replacement.
#"
function diff() {
  command diff "$@"

  _deprecate_command diff delta
}
