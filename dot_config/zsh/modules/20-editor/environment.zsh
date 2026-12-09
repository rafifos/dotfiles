#!/usr/bin/env zsh
# Selects the editor for every shell that needs one.
#
# A value that is already set wins, so a caller can select another editor. The
# test for a command is cheap, and it runs in every shell, because git and other
# tools read `EDITOR` from a non-interactive shell too.

# The terminal editor, in order of preference. `vi` is present on almost every
# system, so `nano` is the last resort.
if [[ -z $EDITOR ]]; then
  for editor_candidate in hx vim vi nano; do
    if (($+commands[$editor_candidate])); then
      export EDITOR=$editor_candidate
      break
    fi
  done

  unset editor_candidate

  # Flags for the editor that this file selected. A `vim` swap file blocks the
  # next `git commit` when the previous one did not close, so `-n` disables it.
  # `nano -N` stops the conversion of an existing file to another line ending.
  case $EDITOR in
    vim | vi) export EDITOR="$EDITOR -n" ;;
    nano) export EDITOR="$EDITOR -N" ;;
  esac
fi

# The graphical editor. `code --wait` is selected when the session is local and
# one of these is true: the shell runs inside VS Code, or the shell has no
# terminal program at all and a window is possible. Any other terminal emulator
# keeps the terminal editor, so a commit from Ghostty stays in Ghostty.
if [[ -z $VISUAL ]]; then
  typeset editor_visual=$EDITOR

  if (($+commands[code])) && [[ -z $SSH_CONNECTION && -z $SSH_TTY ]] &&
    [[ $OSTYPE == darwin* || -n $DISPLAY || -n $WAYLAND_DISPLAY ]] &&
    [[ -z $TERM_PROGRAM || $TERM_PROGRAM == vscode ]]; then
    editor_visual='code --wait'
  fi

  [[ -n $editor_visual ]] && export VISUAL=$editor_visual

  unset editor_visual
fi

# Colors the `man` output through bat, and keeps the paging. Without bat, `man`
# gets the selected editor in read-only mode instead, because a pager must not
# let the reader change the page.
#
# `nano` has no flag for a man page, so it only gets the read-only flag and the
# smooth scroll. `hx` has no read-only flag, and keeps the `10-less` pager.
if [[ -z $MANPAGER ]]; then
  if (($+commands[bat])) && (($+commands[col])); then
    export MANPAGER="sh -c 'col -bx | bat --style=plain --language=man'"
  else
    case ${EDITOR%% *} in
      vim | vi) export MANPAGER='vim -R -M -n -c "set ft=man" -' ;;
      nano) export MANPAGER='nano -v -S' ;;
    esac
  fi
fi
