#!/usr/bin/env zsh
#;
# tar()
# Archives files and suggests `ouch` as a replacement.
#"
function tar() {
  command tar "$@"

  _deprecate_command tar ouch
}

#;
# unrar()
# Extracts RAR archives and suggests `ouch` as a replacement.
#"
function unrar() {
  command unrar "$@"

  _deprecate_command unrar ouch
}

#;
# unzip()
# Extracts ZIP archives and suggests `ouch` as a replacement.
#"
function unzip() {
  command unzip "$@"

  _deprecate_command unzip ouch
}

#;
# zip()
# Creates ZIP archives and suggests `ouch` as a replacement.
#"
function zip() {
  command zip "$@"

  _deprecate_command zip ouch
}
