# Sets the XDG Base Directory Specification directories when the environment
# doesn't already define them.
# See: https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html
set -q XDG_CACHE_HOME; or set -gx XDG_CACHE_HOME $HOME/.cache
set -q XDG_CONFIG_HOME; or set -gx XDG_CONFIG_HOME $HOME/.config
set -q XDG_RUNTIME_DIR; or set -gx XDG_RUNTIME_DIR $HOME/.local/run
set -q XDG_STATE_HOME; or set -gx XDG_STATE_HOME $HOME/.local/state
set -q XDG_DATA_HOME; or set -gx XDG_DATA_HOME $HOME/.local/share

# Falls back to the XDG defaults when the environment doesn't define them.
set -q XDG_CONFIG_DIRS; or set -gx XDG_CONFIG_DIRS /etc/xdg
set -q XDG_DATA_DIRS; or set -gx XDG_DATA_DIRS /usr/local/share:/usr/share

if set -q WSL_DISTRO_NAME
    # Fixes ssh commands on WSL
    alias ssh 'ssh.exe'
    alias ssh-add 'ssh-add.exe'
end

# Points SSH-based signing at 1Password's agent when it's available.
if not set -q SSH_AUTH_SOCK; and test -S ~/.1password/agent.sock
    set -gx SSH_AUTH_SOCK ~/.1password/agent.sock
end

# Set's the output of various programs to use the ISO 8601 format.
# See: https://www.gnu.org/software/coreutils/manual/html_node/Formatting-file-timestamps.html
set -Ux TIME_STYLE iso

# Loads Homebrew if it's available.
test -d ~/.linuxbrew; and eval (~/.linuxbrew/bin/brew shellenv)
test -d /home/linuxbrew/.linuxbrew; and eval (/home/linuxbrew/.linuxbrew/bin/brew shellenv)
test -d /opt/homebrew; and eval (/opt/homebrew/bin/brew shellenv)

# Disables automatic updates for Homebrew casks.
set -Ux HOMEBREW_NO_UPGRADE_AUTO_UPDATES_CASKS 1

# Prepends local binary directory if it's present.
test -d ~/.local/bin; and fish_add_path ~/.local/bin

# Configure pinentry to use the correct TTY.
# See: https://wiki.archlinux.org/title/GnuPG#:~:text=gpg-agent%20%5B3%5D.-,Configure%20pinentry%20to%20use%20the%20correct%20TTY,-Also%20set%20the
set -gx GPG_TTY (tty)

# Launches gpg-agent if it's not already running.
gpgconf --launch gpg-agent

# Uses CachyOS' optimized build flags from makepkg.conf when available.
if grep -q '^ID=cachyos' /etc/os-release 2>/dev/null; and test -f /etc/makepkg.conf
    set -l makepkg_flags (bash -c 'source /etc/makepkg.conf; printf "%s\n" "$CFLAGS" "$CXXFLAGS" "$LDFLAGS" "$LTOFLAGS" "$MAKEFLAGS" "$NINJAFLAGS" "$DEBUGFLAGS" "$DEBUG_CXXFLAGS"')
    set -gx CFLAGS $makepkg_flags[1]
    set -gx CXXFLAGS $makepkg_flags[2]
    set -gx LDFLAGS $makepkg_flags[3]
    set -gx LTOFLAGS $makepkg_flags[4]
    set -gx MAKEFLAGS $makepkg_flags[5]
    set -gx NINJAFLAGS $makepkg_flags[6]
    set -gx DEBUGFLAGS $makepkg_flags[7]
    set -gx DEBUG_CXXFLAGS $makepkg_flags[8]
else if type -q brew
    # Uses Homebrew's OpenSSL when compiling.
    # See: https://mise.jdx.dev/lang/python.html#troubleshooting-errors-with-homebrew
    set -gx CFLAGS "-I"(brew --prefix openssl)"/include"
    set -gx CXXFLAGS "-I"(brew --prefix openssl)"/include"
    set -gx LDFLAGS "-L"(brew --prefix openssl)"/lib"
end

# Builds Python with optimizations and link-time optimizations (LTO).
# See: https://github.com/pyenv/pyenv/tree/master/plugins/python-build#building-for-maximum-performance
set -Ux PYTHON_BUILD_FREE_THREADING 1
set -Ux PYTHON_CONFIGURE_OPTS '--enable-optimizations --with-lto'
set -Ux PYTHON_CFLAGS '-march=native -mtune=native'

# Activates mise if it's installed.
# See: https://mise.jdx.dev/getting-started.html#activate-mise
type -q mise; and mise activate fish | source

# Starship PATH config.
# See:
#  1. https://starship.rs/config/#config-file-location
#  2. https://starship.rs/config/#logging
set -Ux STARSHIP_CONFIG ~/.config/starship/starship.toml
set -Ux STARSHIP_CACHE ~/.cache/starship

# Environment variables for interactive shells.
if status --is-interactive
    # Sets the default pager to less with some options.
    set -gx PAGER 'less --RAW-CONTROL-CHARS --quit-if-one-screen --no-init --quit-on-intr --chop-long-lines'

    # Configures the catppuccin theme.
    # fish_config theme save "Catppuccin Mocha"

    # Sets helix as the default editor if it's installed.
    if type -q hx
        set -gx EDITOR hx
    end

    # Configures fd as the default command for fzf.
    if type -q fd
        # Follows symlinks and hidden files, but excludes the .git directory, with colored output.
        set -gx FZF_DEFAULT_COMMAND 'fd --type file --color=always --follow --hidden --exclude .git --strip-cwd-prefix'
        set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
        set -gx FZF_DEFAULT_OPTS --ansi
    end

    if test (uname) = Darwin
        # Prepends uutils-coreutils to the PATH.
        # See: https://formulae.brew.sh/formula/uutils-coreutils
        fish_add_path --prepend (brew --prefix uutils-coreutils)/libexec/uubin

        # Prepends uutils-findutils to the PATH.
        # See: https://formulae.brew.sh/formula/uutils-findutils
        fish_add_path --prepend (brew --prefix uutils-findutils)/libexec/uubin

        # Prepends uutils-diffutils to the PATH.
        # See: https://formulae.brew.sh/formula/uutils-diffutils
        fish_add_path --prepend (brew --prefix uutils-diffutils)/libexec/uubin
    end
end
