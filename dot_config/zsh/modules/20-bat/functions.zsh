#!/usr/bin/env zsh
#;
# cat()
# Concatenates files and suggests `bat` as a replacement.
#"
function cat() {
  command cat "$@"

  _deprecate_command cat bat
}
