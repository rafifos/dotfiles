# zsh configuration

The shell loads its files from `modules/`. Two entry points source the
modules, and no other file sources them.

```text
~/.zshenv                  sets ZDOTDIR, then sources ~/.config/zsh/.zshenv
~/.config/zsh/.zshenv      env phase: sources modules.zsh, then runs _zsh_source_phase env
~/.config/zsh/.zshrc       interactive phase: sources modules.zsh, then runs _zsh_source_phase interactive
~/.config/zsh/modules.zsh  manifest and loader
~/.config/zsh/modules/     the modules
```

`modules.zsh` is the only file that sets the load order and the load
conditions. No glob selects a module, and the name of a module directory does
not load it. Only the manifest line loads it. No module sources another module.

## Rules

1. Use one directory for one module. Name the directory `<NN>-<topic>`. A
   module covers one topic: a command, a program family, or a shell task.
2. Load modules from `.zshenv` and `.zshrc` only. Each entry point runs one
   phase.
3. Keep a shared helper in `00-core`. Do not source one module from another
   module.
4. Keep vendor code, plugin source, and framework configuration out of this
   tree. zimfw supplies the plugins. Store their settings here.
5. Set the load conditions in the manifest only. Write a condition in the form
   `<module>:<command>`. If a module needs a smaller condition, do the test in
   the module body. Stop the module early when the test fails. Do not use the
   test to decide if the module loads.
6. Write the role files of the module. A module without `functions.zsh`
   defines no functions.

## Phases

The role sets the phase. A module does not select a phase.

| phase | sourced by | runs for | roles |
| --- | --- | --- | --- |
| environment | `.zshenv` | all shells, interactive and non-interactive | `environment`, `options` |
| login | `.zprofile` | login shells, before `.zshrc` | `login` |
| interactive | `.zshrc` | interactive shells only | `aliases`, `functions`, `key_bindings`, `completion`, `init` |
| logout | `.zlogout` | login shells, on exit | `logout` |

The environment phase runs for scripts, for `zsh -c`, for remote ssh/scp/rsync
sessions, and for editor integrations. Code that needs a terminal, a prompt, or
a plugin belongs to the interactive phase.

The login phase runs one time for each login shell. Keep its work idempotent,
because a nested login shell runs it again. Do not put interactive code there:
it runs before `.zshrc`.

## Roles

The filename gives the role. A file with another name is never sourced.

| role | contains | contains no |
| --- | --- | --- |
| `environment.zsh` | `export`, `typeset -gx`, `path` and `fpath` edits | aliases, functions, output, interactive code |
| `options.zsh` | `setopt`, `unsetopt`, `zstyle`, unexported parameters | aliases, functions, output |
| `aliases.zsh` | `alias`, `unalias`, helpers in the `globalias` style | functions, exports, invocation |
| `functions.zsh` | `function` definitions | calls at the top level, exports, output |
| `key_bindings.zsh` | `bindkey`, `zle -N`, widget bodies | exports, aliases, the prompt |
| `completion.zsh` | `compdef`, `zstyle ':completion:*'`, compinit glue | the prompt, key bindings |
| `init.zsh` | `_cached_eval tool init zsh`, cache builds, one-time setup | new aliases, new exports, new policy |
| `login.zsh` | paths and variables for a login session | aliases, functions, the prompt, output |
| `logout.zsh` | cleanup before a login shell exits | setup, new exports, output |

`init` is last. It is the only role that can run a program and keep the
definitions that the program makes.

### Cached eval

An `init` role must not call `eval` on a command substitution directly. Pass the
command to `_cached_eval` from `00-core` instead. That helper uses the zimfw
`smartcache` module when it is loaded, and a plain eval when it is not.

```zsh
_cached_eval starship init zsh
_cached_eval fzf --zsh
```

This keeps the shell correct while zimfw is absent. It also removes the program
spawn from the startup path when zimfw is present.

### Cached completion

Use `_cached_comp` for a program that writes a completion file. The first
argument is the cache key and the file name. The rest is the command.

```zsh
_cached_comp rustup rustup completions zsh
_cached_comp op op completion zsh
```

The helper writes `_<name>` to `$XDG_DATA_HOME/zsh/site-functions`, which is
already in `fpath`. It generates the file one time, then reuses it. With
`smartcache` present it uses the plugin cache instead.

`compinit` runs before the modules, so the helper sources a file that it creates
in the current session. A file that already exists needs no work.

## Bands

The number sets the position of a module. The band sets the permitted content.
Keep a gap of ten, so you can add a module later without a renumbering.

| band | contents |
| --- | --- |
| `00-09` | the shell: base environment, options, shared helpers, color palette, key bindings |
| `10-19` | OS and POSIX tooling: homebrew, toolchain, coreutils, grep, less, sudo, wsl, gnupg, wget, vte |
| `20-29` | one CLI application: aliases or wrappers for one command |
| `30-39` | a third-party integration or a zim plugin: settings and its `init.zsh` |
| `40-49` | the prompt and the theme, when it is not an integration |
| `80-89` | extras, with no dependency in either direction |
| `90-99` | local overrides for one machine, loaded last |

`90-local` is reserved and is in the manifest. Put machine-specific or secret
material there, in role files. The loader skips the module if it is absent.

## Startup files

zsh reads five startup files. The first is `~/.zshenv`, because `ZDOTDIR` is
not set at that point. This tree supplies four of the five, and the fifth has
no use here.

| file | read by | phase |
| --- | --- | --- |
| `.zshenv` | all shells | environment |
| `.zprofile` | login shells, before `.zshrc` | login |
| `.zshrc` | interactive shells | interactive |
| `.zlogin` | login shells, after `.zshrc` | not used |
| `.zlogout` | login shells, on exit | logout |

`.zlogin` runs after the interactive phase. Its work belongs in `.zprofile`
when it must come before `.zshrc`. It belongs in an `init` role when it must
come after. To add it, copy the `.zprofile` entry point, call
`_zsh_source_phase zlogin`, and add a `ZSH_ZLOGIN_ROLES` list.

A macOS terminal window is a login shell. `.zprofile` runs for each new window,
and `.zlogout` runs when that window closes. `.zlogout` does not run when `exec`
replaces the shell.

## Load order

The outer loop is the manifest. The inner loop is the role order. The
`environment` role of a module always runs before its `aliases` role. All roles
of `00-core` run before all roles of `10-coreutils`.

## Add a module

1. Create the directory and add the role files:

   ```fish
   mkdir dot_config/zsh/modules/20-foo
   ```

2. Add one line to `ZSH_MODULES` in `modules.zsh`, in band order. Add
   `:<command>` when the module is necessary only if that command is present.

Do not add a glob. Do not change an entry point. Do not add a registration.

## Boundaries with zimfw

zimfw supplies the plugins, the completions, and the prompt programs. This tree
supplies their settings and the environment in which they run. Do not commit
plugin source here. Do not put behaviour in a `30-*` module when zim already
supplies that behaviour.

## Abbreviations

`30-abbr` holds the abbreviations, which the `olets/zsh-abbr` plugin from
`.zimrc` supplies. An abbreviation expands as you type, so the history holds the
full command. An alias hides the expansion from the history.

Use an abbreviation for a name that only adds flags to the command it names.
Keep an alias when the name runs something else, or when a function does more
than the expansion.

```zsh
abbr -S --force --quieter cp="cp -vi"
```

`-S` keeps the abbreviation in the session, so chezmoi owns the list. The
plugin then never writes a file that the repository does not track. `--force` is
necessary, because the plugin refuses a name that is also a command name.
