#!/usr/bin/env zsh
# The file to which fzf's history will be saved.
local FZF_CACHE_DIR=$XDG_CACHE_HOME/fzf
local FZF_HISTFILE=$FZF_CACHE_DIR/history

# Ensures FZF_HISTFILE exists.
[[ ! -d $FZF_CACHE_DIR ]] && mkdir -p $FZF_CACHE_DIR

# Use fzf in fullscreen mode with command line at the bottom, allow to cycle through results when moving out
# of range at the bottom or start and always use 2 spaces for tab stops.
FZF_DEFAULT_OPTS+="
  --no-height
  --no-reverse
  --cycle
  --tabstop=2"

# Set the path to the search history file and use the same maximum number of entires like for the ZSH
# command history.
FZF_DEFAULT_OPTS+="
  --history=$FZF_HISTFILE
  --history-size=10240"

# Adjust the colors to match the Catppuccin Mocha theme.
# @see: https://github.com/catppuccin/fzf
FZF_DEFAULT_OPTS+="
  --color bg+:$CATPPUCCIN_SURFACE0,bg:$CATPPUCCIN_BASE,spinner:$CATPPUCCIN_ROSEWATER,hl:$CATPPUCCIN_RED
  --color fg:$CATPPUCCIN_TEXT,header:$CATPPUCCIN_RED,info:$CATPPUCCIN_MAUVE,pointer:$CATPPUCCIN_ROSEWATER
  --color marker:$CATPPUCCIN_LAVENDER,fg+:$CATPPUCCIN_TEXT,prompt:$CATPPUCCIN_MAUVE,hl+:$CATPPUCCIN_RED
  --color selected-bg:$CATPPUCCIN_SURFACE1
  --color border:$CATPPUCCIN_OVERLAY0,label:$CATPPUCCIN_TEXT"

export FZF_DEFAULT_OPTS

# Options to fzf command
export FZF_COMPLETION_OPTS='+c -x'

# The `fd` commands. The list carries no color, so `--ansi` is not necessary:
# `--ansi` makes the first scan slower, and the preview already shows the color.
if (($+commands[fd])); then
  # A plain list for a bare `fzf` call.
  export FZF_DEFAULT_COMMAND='fd --type file --follow --hidden --exclude .git --strip-cwd-prefix'

  # The ^T binding can select a file or a directory.
  export FZF_CTRL_T_COMMAND='fd --type file --type directory --follow --hidden --exclude .git --strip-cwd-prefix'

  # The alt-c binding lists directories only.
  export FZF_ALT_C_COMMAND='fd --type directory --follow --hidden --exclude .git --strip-cwd-prefix'

  # The `**` trigger calls these functions, and they receive the directory as
  # `$1`. Without them, fzf runs `find`, which is slower on a large tree.
  #
  # `${1:#.}` gives an empty value when the directory is `.`, so `fd` gets no
  # path argument and prints `name` instead of `./name`. `--strip-cwd-prefix`
  # cannot do this job, because it rejects a path argument.
  function _fzf_compgen_path() {
    fd --type file --type directory --follow --hidden --exclude .git . ${1:#.}
  }

  function _fzf_compgen_dir() {
    fd --type directory --follow --hidden --exclude .git . ${1:#.}
  }
fi

# The program that lists a directory in the preview window.
if (($+commands[eza])); then
  typeset fzf_ls_cmd='eza --group-directories-first --color=always'
elif (($+commands[lsd])); then
  typeset fzf_ls_cmd='lsd --group-directories-first --color=always'
else
  # BSD `ls` has no `--color`, and `-G` means two different things in BSD and
  # GNU, so this branch makes no color claim.
  typeset fzf_ls_cmd='ls -1F'
fi

# A file preview needs a program that renders one.
typeset fzf_preview_file=''
if (($+commands[bat])); then
  fzf_preview_file='bat --color=always --style=plain --line-range :500'
fi

# The preview follows the type of the item: a directory gets a list, and a file
# gets its content. `test` is a builtin in Zsh, Bash and Fish, so the preview
# works whatever `$SHELL` is.
FZF_CTRL_T_OPTS="--scheme=path --bind 'ctrl-/:toggle-preview'"
if [[ -n $fzf_preview_file ]]; then
  FZF_CTRL_T_OPTS+=" --preview 'test -d {} && $fzf_ls_cmd -1F -- {} || $fzf_preview_file -- {}'"
else
  FZF_CTRL_T_OPTS+=" --preview '$fzf_ls_cmd -1F -- {}'"
fi

FZF_ALT_C_OPTS="--scheme=path --bind 'ctrl-/:toggle-preview'"
FZF_ALT_C_OPTS+=" --preview '$fzf_ls_cmd -1F -- {}'"

export FZF_CTRL_T_OPTS
export FZF_ALT_C_OPTS

# The command history has an order that matters, so it is not sorted by score.
export FZF_CTRL_R_OPTS='--scheme=history'

unset fzf_ls_cmd fzf_preview_file

# Unset local variables for cleanup.
unset FZF_CACHE_DIR
unset FZF_HISTFILE
