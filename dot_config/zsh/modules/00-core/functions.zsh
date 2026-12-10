#!/usr/bin/env zsh
#;
# _deprecate_command()
# Prints a deprecation warning after a command runs.
# @param command: The name of the deprecated command
# @param alternative: The name of the replacement
#"
function _deprecate_command() {
  if [[ -o interactive && -n $1 ]]; then
    print -u2 -P -n 'Deprecation warning: '
    print -u2 -P -n "%F{red}$1%f "
    print -u2 -P -n 'is deprecated. Use '
    print -u2 -P -n "%F{blue}$2%f "
    print -u2 'instead.'
  fi
}

#;
# _cached_eval()
# Runs a command and evaluates its output. It uses `smartcache` when that
# command is available, and a plain eval when it is not.
# @param cmd: The command and its arguments
#"
function _cached_eval() {
  if (($+functions[smartcache])); then
    smartcache eval "$@"
  else
    eval "$("$@")"
  fi
}

#;
# _cached_comp()
# Writes the completion output of a command to a file in `fpath`. It uses the
# `smartcache` completion cache when available, and a local file when not.
# @param name: The cache key and the completion file name
# @param cmd: The completion command and its arguments
#"
function _cached_comp() {
  local name=${1:?name required}
  shift

  # `smartcache comp NAME ARGS...` writes `_NAME` and runs `NAME ARGS...`, so
  # NAME carries the command twice: once as the file name, once as the program.
  # The call therefore passes `$@` alone, and only for a program whose
  # completion file name matches its command. For `mo` the file is `_mole`, so
  # that case keeps its own cache below.
  if (($+functions[smartcache])) && [[ $name == ${1:t} ]]; then
    smartcache comp "$@"
    return
  fi

  local comp_dir=$XDG_DATA_HOME/zsh/site-functions
  local comp_file=$comp_dir/_$name
  local comp_tmp=$comp_file.tmp

  [[ -d $comp_dir ]] || mkdir -p $comp_dir
  [[ -f $comp_file ]] && return

  if "$@" >| $comp_tmp; then
    mv -f $comp_tmp $comp_file

    # compinit already ran, so load the new file in this session.
    [[ -o interactive ]] && (($+_comps)) && source $comp_file
  else
    rm -f $comp_tmp
    return 1
  fi
}
