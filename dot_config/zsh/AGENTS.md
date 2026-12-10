# AGENTS.md

These instructions apply to an agent that edits `~/.config/zsh`. The
human-facing reference is `README.md`. This file is the enforcement checklist
and does not repeat `README.md`.

## Hard rules

1. Do not vendor a plugin, a theme, or a framework. zimfw supplies them.
2. Do not add a glob. Do not write `source $ZDOTDIR/modules/**/*.zsh`, and do
   not use `(N)` on the module tree. The manifest in `modules.zsh` is the only
   registration point.
3. Do not add an `if` that decides if a module loads, outside `modules.zsh`.
   Set the condition in `ZSH_MODULES` with one line: `20-docker:docker`.
4. Do not source a module from another module. Put a shared helper in
   `00-core`, which the manifest already orders first.
5. Do not create a file with a name that is not a role. The set is
   `environment.zsh`, `options.zsh`, `login.zsh`, `aliases.zsh`,
   `functions.zsh`, `key_bindings.zsh`, `completion.zsh`, `init.zsh`,
   `logout.zsh`. The loader ignores a file with another name, and you will not
   see an error.
6. Do not put interactive code in `.zshenv`, or in an `environment` or an
   `options` role. These files run for `zsh -c`, for scripts, and for remote
   ssh/scp/rsync sessions. Output, a prompt, or a key binding in them breaks
   those sessions.
7. Do not put interactive code in `.zprofile` or in a `login` role. These run
   before `.zshrc`, so no alias, function, or plugin is available yet.
8. Keep a gap of ten between bands: `00`, `10`, `20`, `30`, `40`, `80`, `90`.
   You can then add a module without a renumbering.
9. Do not leave a stub file in an empty module. An empty directory is not
   deployed. Delete the directory and delete the manifest line.

## Add a module

1. Create the directory and add the role files:

   ```fish
   mkdir dot_config/zsh/modules/20-foo
   ```

2. Add one line to `ZSH_MODULES` in band order.

Do not change an entry point. Do not add an ignore entry. Do not add a
registration.

## Verifying a change

Run these three checks. A `zsh -n` pass alone does not find a module that never
loads, or a role that does nothing.

```fish
# 1. syntax of every file
for f in (command find dot_config/zsh -name '*.zsh' -type f) dot_config/zsh/modules.zsh
    zsh -n $f; or echo "FAIL $f"
end

# 2. every phase loads from the source tree, without your own zshrc interfering
set -x ZDOTDIR $PWD/dot_config/zsh
zsh -f -c 'source $ZDOTDIR/modules.zsh; for p in env login interactive logout; _zsh_source_phase $p; print OK'

# 3. chezmoi still resolves the tree and honours the local ignore
chezmoi managed --include=files | command grep 'config/zsh'
```

For a module that runs only under a condition, test the guarded branch
directly. Do not rely on the manifest for that test.

## Traps already found in this tree

- `00-core/options.zsh` sets `SH_WORD_SPLIT`. After that module runs, an
  unquoted array expansion splits an element that contains a space. Always write
  `for item in "${array[@]}"`, and quote the value in an assignment.
- An `init.zsh` that calls `eval "$(tool init zsh)"` spawns the program on every
  interactive shell. Pass the command to `_cached_eval` instead. That helper
  uses zimfw's `smartcache` module when present, and a plain eval when not.
- A `brew --prefix` call in the env phase costs about 320 ms on every shell.
  That cost includes `zsh -c` and a script with a zsh shebang. Use
  `$HOMEBREW_PREFIX` when `10-homebrew` has run, or move the work to the login
  phase.

- `.chezmoi.osRelease.idLike` stops the command on macOS, where `osRelease` is
  an empty map. It also stops on plain Debian and Arch, which have no
  `ID_LIKE`. Use `dig "idLike" "" .chezmoi.osRelease` in a chezmoi template,
  and never use dotted access.
- A hardcoded `/opt/homebrew` path in a config that also deploys to Linux
  breaks that Linux host. Use `lookPath`, `PATH`, or `.chezmoi.os`.
- A module that only sets plugin options does nothing when that plugin is
  absent, and it gives no error. Check `.zimrc` before you trust it.
- Four modules of that kind existed here. They are gone.
- `abbr` refuses a name that is also a command name, and `cp` is a command name.
  Pass `--force`, and `--quieter` so the shell startup stays silent.
- A `--user` abbreviation writes to the plugin file, which the repository does
  not track. Use `--session` so chezmoi stays the only source.
- `alias sudo='sudo '` is in `10-sudo`. A function with the name `sudo` or
  `apt` prevents alias expansion for `sudo <alias>`. Keep these as aliases, or
  as functions that call `command`.

## Scope

Change files under `dot_config/zsh/` only. Use the fish tree to confirm
behaviour. Do not copy fish files into this tree: fish abbreviations, `fundle`
plugins, and `__fish_*` internals have no zsh equivalent here.
