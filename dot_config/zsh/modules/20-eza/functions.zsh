#!/usr/bin/env zsh
#;
# eza()
# Lists directory contents with a default set of options when you give no
# arguments.
#"
function eza() {
  local -a default_args=(
    --oneline
    --long
    --hyperlink
    --all
    --group-directories-first
    --group
    --header
    --mounts
    --git
    --git-repos
    --time-style=long-iso
    --no-permissions
    --octal-permissions
  )

  if (($# == 0)); then
    command eza "${default_args[@]}"
  else
    command eza "$@"
  fi
}
