# direnv

## what
What does direnv do when you `cd` into a folder with an `.envrc`, and when
you leave it?
---
The shell hook (`eval "$(direnv hook zsh)"`) runs before each prompt (in
zsh also on every `cd`). On entering, it runs the nearest `.envrc` (a bash script) in a subshell and
applies the variables it exported to your shell; on leaving, it restores
what was there before.

## allow-model
Why does direnv say `.envrc is blocked`, and when does it say it again?
---
An `.envrc` runs code, so it loads only after `direnv allow` of that exact
content (path + hash in `~/.local/share/direnv/allow`). Any edit blocks it
again, as does `direnv block`.

## commands
Name the direnv subcommands and what each does: allow, block, edit, reload,
status, exec, prune.
---
`allow` (alias `permit`, `grant`) trusts it; `block` (`deny`, `revoke`)
takes that back; `edit` opens `$EDITOR` and allows on save; `reload` forces
a reload; `status` shows the loaded and found file, allowed state and
watches; `exec DIR cmd` runs a command with DIR's environment; `prune`
forgets allows of deleted files.

## only-exports (react)
Your `.envrc` defines `alias k=kubectl` and a function `deploy() {...}`, but
neither exists in your shell. Why?
---
direnv only carries environment variables back to your shell, not aliases,
functions or shell options (the `.envrc` runs in a separate bash). A `cd`
or `set -o` in it doesn't touch your shell either. Put a script in a folder
and `PATH_add` it instead.

## nearest-only
A folder and its subfolder both have an `.envrc`. Which runs inside the
subfolder?
---
Only the nearest one. The subfolder's `.envrc` loads the parent's only if
it says `source_up` (or `source_up_if_exists`).

## path-add
`PATH_add` vs `path_add`?
---
`PATH_add DIR...` prepends folders (relative to the `.envrc`, made
absolute) to `PATH`. `path_add VAR DIR` does it for any path-like variable,
e.g. `path_add PYTHONPATH src`; `path_rm VAR PATTERN` removes entries.

## dotenv
`dotenv` vs `dotenv_if_exists`?
---
Both read `KEY=value` lines (default `.env`) and export them. `dotenv`
fails if the file is missing; `dotenv_if_exists` skips it quietly. Neither
re-reads on edit unless you also `watch_file .env`.

## source-env
`source_env`, `source_env_if_exists`, `source_up`: what do they load?
---
`source_env FILE_OR_DIR` loads another env file (a folder means its
`.envrc`), and watches it. `_if_exists` skips a missing one (typical:
`.envrc.local` for personal overrides). `source_up` loads the next `.envrc`
up the tree. Each must be allowed.

## watch
What does `watch_file` do, and `watch_dir`?
---
They add files (or a folder's files) to the list direnv checks before each
prompt: if one changed, it reloads. `.envrc` and the allow file are always
watched. nix-direnv also uses the list to decide when its cache is stale.

## strict (medium)
What does `strict_env` change, and why isn't it on by default?
---
It runs the rest of the `.envrc` with `set -euo pipefail`, so a failing
command or unset variable stops the load instead of leaving you a half-set
environment. Old `.envrc` files rely on the lax default;
`strict_env = true` in `direnv.toml` turns it on everywhere.
`unstrict_env CMD` runs one command without it.

## required (medium)
What does `env_vars_required VAR` do on its own, without `strict_env`?
---
It logs `env var VAR is required but missing/empty` and returns 1, but the
rest of the `.envrc` still runs. Combine it with `strict_env` to stop there.

## helpers
What are `has`, `log_status`, `log_error`, `expand_path`, `find_up`?
---
`has CMD`: is CMD on PATH. `log_status` / `log_error`: print a
`direnv: ...` line (error in red). `expand_path REL`: absolute path relative
to the `.envrc`. `find_up FILE`: nearest FILE up the tree.

## layout
What do `layout python3`, `layout node`, `layout go` set up?
---
`python3`: a virtualenv in `.direnv/python-3.x`, activated (`VIRTUAL_ENV`,
PATH). `node`: `node_modules/.bin` on PATH. `go`: `GOPATH` in
`.direnv/go` (and its bin on PATH). Also `layout uv`, `layout pipenv`,
`layout ruby`, `layout php`.

## layout-dir
What is `.direnv/` in a project, and what belongs in `.gitignore`?
---
direnv's per-project layout folder (`direnv_layout_dir`): venvs,
nix-direnv's cached shells and GC roots, `bin/nix-direnv-reload`. Ignore
`.direnv/`; commit the `.envrc` if the team uses direnv.

## config-files
What do `direnvrc`, `lib/*.sh` and `direnv.toml` in `~/.config/direnv`
hold?
---
`direnvrc` and `lib/*.sh`: bash sourced before every `.envrc` (your own
stdlib functions; home-manager puts nix-direnv in `lib/hm-nix-direnv.sh`).
`direnv.toml`: settings (`[global]`, `[whitelist]`). The folder is
`$DIRENV_CONFIG` if set (NixOS sets `/etc/direnv`), else
`$XDG_CONFIG_HOME/direnv`.

## toml-global (medium)
Name `[global]` settings in `direnv.toml`.
---
`load_dotenv` (a `.env` counts when there is no `.envrc`), `strict_env`,
`hide_env_diff` (no `+VAR -VAR` line), `warn_timeout` ("5s"; also
`DIRENV_WARN_TIMEOUT`), `log_format` (`"-"` silences it), `log_filter`,
`disable_stdin`, `bash_path`.

## whitelist (medium)
`[whitelist] prefix` vs `exact`?
---
`prefix = [ "~/code" ]` trusts every `.envrc` below those folders, edits
included, without `direnv allow`. `exact` trusts only the listed files or
folders. Never whitelist where you clone other people's code.

## quiet
How do you make direnv stop printing `direnv: loading` and the export diff?
---
`export DIRENV_LOG_FORMAT=""` (old way) or `log_format = "-"` under
`[global]` for the log lines; `hide_env_diff = true` for just the
`direnv: export +A -B` line.

## nix-direnv
What does nix-direnv add over direnv's own `use nix` / `use flake`?
---
A cache: the dev shell's environment is saved in `.direnv/` and reused
until a watched file changes, so `cd` is instant and works offline. The
shell's store path is a GC root, so `nix-collect-garbage` keeps it.

## nix-direnv-cache (medium)
When does nix-direnv rebuild its cached shell?
---
When the cache is missing or a watched file is newer: for `use flake`,
`flake.nix`, `flake.lock`, `devshell.toml`, `~/.direnvrc`,
`~/.config/direnv/direnvrc`, plus your `watch_file`s; for `use nix`,
`shell.nix` / `default.nix`. Files the flake imports (`./env.nix`) or the
registry are not watched unless you add them.

## nix-direnv-roots (medium)
What GC roots does nix-direnv keep in `.direnv`?
---
`flake-profile-<hash>` (or `nix-profile-*`): the dev shell's environment;
`flake-inputs/`: every flake input's source (from `nix flake archive`), so
the shell rebuilds offline after a GC. Deleting `.direnv` drops them.

## use-flake-args (medium)
How do you pass flags like `--override-input` or `--impure` through
`use flake`?
---
After the flake ref: `use flake . --override-input nixpkgs nixpkgs`. The ref
must come first (`use flake .#dev --impure`); everything goes to
`nix print-dev-env`. Each distinct argument list gets its own cache.

## fallback (react, medium)
After you break `flake.nix`, direnv still loads, with
`nix-direnv: Evaluating current devShell failed. Falling back to previous
environment!`. What is happening?
---
nix-direnv keeps the last good cache when the new evaluation fails, so you
keep working on the old shell. Fix the flake; `nix_direnv_disallow_fallback`
in `.envrc` makes it fail hard instead.

## manual-reload
What do `nix_direnv_manual_reload` and `nix-direnv-reload` do?
---
With `nix_direnv_manual_reload` (before `use flake`) a stale cache is only
reported ("cache is out of date"), never rebuilt on `cd`.
`nix-direnv-reload` (in `.direnv/bin`, on PATH inside) rebuilds it now.

## untracked (react, medium)
In a git repo, `use flake` fails with "path ... does not exist" for a file
you just created. Why?
---
A flake in a git repo sees only files git tracks. `git add` the file (no
commit needed), or use `use flake path:.` to read the folder as is.

## instant
What does direnv-instant change compared with direnv's own hook?
---
It replaces `direnv hook`: the prompt returns at once while a daemon runs
direnv in the background, then signals the shell (SIGUSR1) to apply the
result. On revisit it applies the cached environment instantly and
revalidates behind it. After 4 seconds (`mux_delay`) it opens a tmux
(zellij, kitty...) pane with direnv's output, where you can Ctrl-C it.

## instant-pair
Why pair direnv-instant with nix-direnv, and what must you remove?
---
nix-direnv's GC roots keep the store paths of the environment
direnv-instant cached, so a GC doesn't pull them away. Its hook replaces
`eval "$(direnv hook ...)"`: never run both. Its home-manager module does
it for you, forcing `programs.direnv.enableZshIntegration` (and bash, fish)
to false.

## export-mechanism (medium)
What does the direnv hook actually run, and how does leaving a folder put
your old values back?
---
It runs `direnv export zsh` (or `bash`, `fish`...). direnv runs the
`.envrc` in a child `bash` with its stdlib loaded, compares the environment
before and after, and prints shell code (`export` and `unset` lines) that
your shell `eval`s. It also exports `DIRENV_DIFF` (the saved diff),
`DIRENV_DIR`, `DIRENV_FILE` and `DIRENV_WATCHES`; on leaving, it uses
`DIRENV_DIFF` to restore the exact old values. `direnv export json` shows
the same diff as JSON. All of it is userspace: the kernel only sees
processes.

## why-eval (medium)
Why can't direnv set variables in your shell by itself, without the hook's
`eval`?
---
Kernel rule: a process gets a copy of its parent's environment at
`execve` and can never change the parent's copy. So no program can set
variables in the shell that started it; the shell has to run code itself.
That's why direnv prints code for the shell to `eval`, why `cd` is a shell
builtin, and why you `source` a script instead of running it.

## when-loads (react, medium)
In bash, `cd proj && echo $FOO` prints nothing, but `echo $FOO` on the next
line prints the value. In zsh both print it. Why? And a script that `cd`s
into `proj`?
---
The bash hook runs only before each prompt (`PROMPT_COMMAND`), so a command
on the same line as the `cd` runs before the load. The zsh hook is in both
`precmd_functions` and `chpwd_functions`, so it also loads on every `cd`,
but only in an interactive top-level shell (not in `( ... )` subshells,
`$ZSH_SUBSHELL`). Scripts never load anything: they have no hook. Use
`direnv exec DIR cmd` there.
