#!/usr/bin/env zsh
#;
# magic_conch_shell()
# Prints a random quote from the Magic Conch shell.
# @see: https://spongebob.fandom.com/wiki/Magic_Conch_shell#Answers
#"
function magic_conch_shell() {
  local -a answers=(
    '"Maybe someday."'
    '"Nothing."'
    '"Neither."'
    '"I don'\''t think so."'
    '"No."'
    '"Yes."'
    '"Try asking again."'
		'"You cannot get to the top by sitting on your bottom."'
		'"I see a new sauce in your future."'
		'"Ask next time."'
		'"Follow the seahorse."'
  )
  local answer=${answers[$(((RANDOM % ${#answers}) + 1))]}
  # A missing palette must not turn the name black, which the terminal cannot
  # show on a dark background. The literal below is the Mocha mauve.
  local name_color=${CATPPUCCIN_MAUVE:-#CBA6F7}

  print -P "Here's what the %U%F{$name_color}Magic Conch shell%f%u has to say:"
  print "> $answer"
}
