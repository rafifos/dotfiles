#!/usr/bin/env zsh
#;
# find()
# Searches a directory tree for files and suggests `fd` as a replacement.
#"
function find() {
  command find "$@"

  _deprecate_command find fd
}
