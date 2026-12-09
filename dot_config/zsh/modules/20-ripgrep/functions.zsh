#!/usr/bin/env zsh
#;
# grep()
# Searches for patterns in files and suggests `ripgrep` as a replacement.
#"
function grep() {
  command grep --color=auto --line-number "$@"

  _deprecate_command grep ripgrep
}
