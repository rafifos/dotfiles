#!/usr/bin/env zsh
#;
# mkd()
# Creates a new directory and directly changes into it.
# @param name: The name of the new directory
# @notes This function is defined next to the user aliases because it's pretty much an alias.
#"
function mkd() {
  mkdir -p "$@" && cd "${@:$#}"
}

#;
# rm()
# Removes files. It asks for confirmation and suggests `rip` as a replacement.
#"
function rm() {
  command rm -vi "$@"
  _deprecate_command rm rip
}

#;
# ls()
# Lists directory contents and suggests `eza` as a replacement.
#"
function ls() {
  command ls -AGgh --color=auto --group-directories-first --time-style='+' "$@"
  _deprecate_command ls eza
}

#;
# remove_path()
# Removes a directory from `$PATH`.
# @param path: The directory to remove
#"
function remove_path() {
  if ((${path[(Ie)$1]})); then
    path=(${path:#$1})

    print "Removed $1 from the path"
  fi
}
