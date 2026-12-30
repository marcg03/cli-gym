# The nix command

## new-vs-old
What are the new `nix` commands for `nix-build`, `nix-shell -p`, `nix-shell`,
`nix-instantiate --eval`, `nix-store -q`, `nix-env -i`?
---
`nix build`, `nix shell`, `nix develop`, `nix eval`, `nix path-info` /
`nix-store` stays useful, `nix profile install`. The new CLI is still
experimental (`nix-command`); both read the same store.

## installables (medium)
What can you pass where `nix build` and friends take an "installable"?
---
A flake output (`nixpkgs#hello`, `.#tool`), a store path (`/nix/store/...`),
`-f file.nix attr` (old-style files), `--expr '...'`. `^name` picks
outputs: `nixpkgs#openssl^dev`, `^*` for all.

## auto-call (medium)
What is auto-calling, and which commands do it?
---
When a file given on the command line evaluates to a function, the CLI
calls it for you: arguments from `--arg NAME EXPR`/`--argstr NAME STRING`,
the rest from their defaults. Done by `nix-build`, `nix-instantiate`,
`nix-shell`, `nix-env -f`, and the new CLI with `-f FILE` or `--expr`. That
is why `nix-build` works on a `{ pkgs ? import <nixpkgs> {} }: ...` file
and `nix eval -f '<nixpkgs>' hello` works on nixpkgs' function.

## auto-call-path (hard)
Which functions does the CLI auto-call when following an attribute path?
---
Each function it has to look inside: the top-level value and any function
met before the last attribute (`-A a.b` calls `a` if `a` is a function).
The value at the end of the path is not called: `nix eval -f f.nix g`
prints `«lambda»` if `g` is a function. `nix-build`/`nix-instantiate` also
call a top-level function with no `-A`.

## auto-call-missing (medium, react)
"cannot evaluate a function that has an argument without a value ('x')"?
---
The CLI tried to auto-call a function whose argument `x` has no default.
Pass it: `--arg x EXPR` (Nix expression) or `--argstr x STRING`.

## import-no-call (medium, react)
Why does `(import <nixpkgs>).hello` fail with "expected a set but found a function"?
---
Auto-calling is only a CLI convenience: inside Nix code, `import` returns
the file's value as is, here nixpkgs' function. Call it yourself:
`(import <nixpkgs> { }).hello`, or `import <nixpkgs> { system = ...;
overlays = [ ... ]; }`.

## who-calls-nixpkgs (medium)
nixpkgs' `default.nix` is a function. Who calls it in each of these?

- `nix eval nixpkgs#hello.version`
- `nix eval -f '<nixpkgs>' hello.version`
- `(import <nixpkgs> { }).hello.version` in a file
---
- `nixpkgs#...`: nixpkgs itself. `ref#attr` always means a flake: Nix reads
  its `flake.nix` and calls only the `outputs` function. There, nixpkgs does
  `import ./. { inherit system; }` and offers the finished set as
  `legacyPackages.<system>`.
- `-f`: the CLI. It auto-calls the function it meets on the way to
  `hello.version`, with the default arguments. No `flake.nix` involved.
- `import` in a file: you, with `{ }`. The language never calls a function
  for you.

## flakes-no-args (medium)
Do flakes take `--arg`?
---
No: flake outputs are not auto-called, and `--arg`/`--argstr` are
rejected ("incompatible with flakes"). A flake output that is a function is
printed as a lambda. Variants go in separate outputs, overrides through
inputs (`--override-input`) or `.override` in Nix code.

## build-flags (medium)
Name useful `nix build` flags.
---
`-L` (`--print-build-logs`), `-o NAME` / `--no-link`,
`--print-out-paths`, `--json`, `--dry-run`, `--rebuild` (build again and
compare), `--keep-going`, `-j N` (`max-jobs`), `--offline`,
`--option NAME VALUE`.

## run-vs-shell
`nix run nixpkgs#cowsay -- hi` vs `nix shell nixpkgs#cowsay -c cowsay hi`?
---
Same result. `nix run` runs the package's one main program; `nix shell`
puts any number of packages on PATH, for a shell or (`-c`) a command.

## print-dev-env (hard)
What is `nix print-dev-env`?
---
Prints a dev shell's environment as a bash script, without starting a
shell: `eval "$(nix print-dev-env)"`. What nix-direnv uses, and handy in
scripts and CI.

## repl (medium)
Name the useful `nix repl` commands.
---
`:lf .` (load this flake: `outputs`, `inputs`), `:l <nixpkgs>` (load a
file), `:p expr` (print fully), `:t` (type), `:doc fn`, `:b drv`
(build), `:e pkg` (open its source), `:r` (reload), `:q`.

## profile (medium)
How do you manage per-user packages with `nix profile`?
---
`nix profile add nixpkgs#ripgrep` (older: `install`), `nix profile list`,
`nix profile remove ripgrep`, `nix profile upgrade --all`,
`nix profile rollback`, `nix profile history`. It replaces `nix-env`; on
NixOS, prefer `environment.systemPackages` or home-manager.

## profile-history-color (medium, react)
`nix profile history | grep ...` gives lines full of `^[[1m`. How do you get
plain text?
---
You can't switch it off: `nix profile history` writes its color codes even into
a pipe, and `NO_COLOR`, `TERM=dumb` and `--log-format` change only Nix's log
messages. Strip them: `sed 's/\x1b\[[0-9;]*m//g'`, or use
`nix-env -p PROFILE --list-generations` for plain output.

## eval-nested-errors (medium, react)
`nix eval -f eval.nix` exits 0 and prints `«error: attribute 'sops' missing»`
inside the value. Why, and how do you get the full error?
---
`nix eval` prints an error in a nested value in place and carries on, without
the trace. `nix-instantiate --eval --strict eval.nix` (or `nix eval --json`)
fails on it and shows where it came from, so use those to debug.

## flake-metadata (easy)
How do you see where a flake comes from, its revision and its locked inputs?
---
`nix flake metadata FLAKE` (`--json` for scripts): URL, locked URL with
revision, last modified, and the input tree. `nix flake show` lists the
outputs instead.

## hashes (medium)
What hash formats does Nix use, and how do you convert between them?
---
nix32 (Nix's base32, old `sha256 = "..."`), base16 (hex), base64, and SRI
(`sha256-<base64>`, `hash = "..."`). `nix hash convert --hash-algo sha256
--to sri HASH`; `nix hash file` / `nix hash path` compute them.

## prefetch (medium)
How do you get the hash for `fetchurl` or `fetchFromGitHub` before building?
---
`nix store prefetch-file URL` (add `--unpack` for fetchzip and GitHub
archives), older `nix-prefetch-url`; `nurl` writes the whole fetcher call.
Or put `lib.fakeHash`, build, and copy the "got:" hash.

## config (easy)
How do you see Nix's effective settings?
---
`nix config show` (all) or `nix config show NAME`, after merging
`NIX_CONF_DIR/nix.conf` (/etc/nix), `~/.config/nix/nix.conf`, `NIX_CONFIG`
and `--option`. `nix config check` diagnoses common problems.

## bundle (hard)
What does `nix bundle` do?
---
Turns a package into something that runs without Nix, using a flake's
`bundlers` output: by default a self-extracting executable (nix-bundle);
`--bundler github:NixOS/bundlers#toDockerImage` and others exist.

## shebang
How does a `#!/usr/bin/env nix` script say which packages it needs?
---
In the following lines that start with `#! nix`, holding `nix` arguments:
`#! nix shell nixpkgs#jq nixpkgs#curl --command bash`. Nix joins them and
appends the script path and its arguments, so it runs
`nix shell ... --command bash script.sh ARGS`.

## shebang-classic
The classic nix-shell shebang, and what `-i` and `-p` do in it?
---
`#!/usr/bin/env nix-shell` then `#! nix-shell -i bash -p jq curl`. `-i`
is the interpreter to run the script with inside the shell, `-p` the
packages from `<nixpkgs>`. Without `-i`, it runs `bash`.

## shebang-details (medium)
In a `nix` shebang: how is a relative flake ref resolved, how do you quote
an expression with spaces, and how do you pin nixpkgs?
---
`./tools#lint` is relative to the script's folder, not your cwd. Quote with
double backticks: ``` #! nix shell --impure --expr ``(import <nixpkgs> {}).python3.withPackages (ps: [ ps.requests ])`` ```.
Pin with a locked ref: `github:NixOS/nixpkgs/<rev>#jq` (nix-shell:
`-I nixpkgs=https://.../<rev>.tar.gz`).

## print-build-logs (medium)
A build fails and Nix shows only its last few log lines. How do you see the
whole log, live or afterwards?
---
- `-L` (`--print-build-logs`): stream every build's full output to stderr
  while it runs, each line prefixed with the package name.
- Without it, a failure shows only the last `log-lines` lines (25 by
  default; `--log-lines 100` raises it).
- Afterwards: `nix log DRV-OR-INSTALLABLE` prints the stored log, without
  building again (the failure message names the `.drv`).

## keep-going (medium, react)
`nix build .#a .#b .#c`: `b` fails. What happens to `a` and `c`, with and
without `--keep-going`?
---
- Without it, Nix stops at the first failure: builds still running are
  killed, so `c` may never be built.
- `--keep-going` builds everything that doesn't depend on the failed one,
  then exits non-zero.
- Either way, no `result` links are made: `nix build` creates the links
  only when every installable succeeds. Find the built paths with
  `nix path-info` or build the good ones again (nothing to do then).

## dry-run (medium)
How do you see what a `nix build` would build and what it would download,
without doing either?
---
`--dry-run`: prints "these N derivations will be built" (the `.drv`s) and
"these N paths will be fetched" with the download and unpacked sizes, then
stops. Already valid paths are not listed, so empty output means nothing to
do. Works for `nix build`, `nix-build`, `nixos-rebuild dry-build`.

## max-jobs-cores (hard)
`-j 4` vs `--cores 4` on a build?
---
- `-j N` (`--max-jobs`): how many derivations build at the same time
  (default 1; `auto` = number of CPUs; `0` = only remote builders).
- `--cores N`: what each build may use, given to it as
  `NIX_BUILD_CORES` (`make -j$NIX_BUILD_CORES`); 0 (default) = all CPUs.
- Total load can reach max-jobs x cores.

## offline-refresh (medium)
`--offline` vs `--refresh`?
---
- `--offline`: no substituters, and every file Nix downloaded before
  counts as up to date, so nothing is fetched.
- `--refresh`: every cached download counts as out of date, so unlocked
  refs (`github:owner/repo` without a rev, `nix flake update`) and
  `fetchTarball` URLs are fetched again.
- In between, Nix reuses such downloads for `tarball-ttl` seconds
  (3600 by default).

## option-flags (medium)
Three ways to change a Nix setting for one command?
---
- `--option NAME VALUE`: any setting, e.g. `--option substituters ''`.
- `--NAME VALUE` (`--max-jobs 8`, `--log-lines 50`); booleans as
  `--NAME` / `--no-NAME` (`--no-sandbox`), and `--extra-NAME` adds to a
  list instead of replacing it (`--extra-substituters URL`).
- `NIX_CONFIG='log-lines = 3'` in the environment, read like extra lines
  of nix.conf (several settings: newline separated). Check the result with
  `nix config show NAME`.
- Settings like `substituters` are honoured only for trusted users or
  trusted values; the daemon ignores the rest with a warning.

## show-trace (medium, react)
An evaluation error ends with "stack trace truncated; use '--show-trace'".
What do you get with it?
---
By default Nix shows only the outermost and innermost frames ("while
calling...", "while evaluating the attribute..."). `--show-trace` prints
every frame from your command down to the error, with file, line and the
code, so you can see which attribute and which call led there. It works on
every command that evaluates (`nix eval`, `build`, `nixos-rebuild`,
`nix-build`). Lazy values only record where they are evaluated, not where
they were written: read the trace from the bottom up.

## verbosity (medium)
How do you make Nix say more or less, and change its log style?
---
- `-v` raises the level one step each time (`-vv`, `-vvv`: talkative,
  chatty, debug); `--debug` jumps to debug. Shows fetches, store
  queries, the commands run.
- `--quiet` lowers it one step.
- `--log-format`: `bar` (progress bar, the default on a terminal),
  `bar-with-logs` (bar plus build logs, like `-L`), `raw` (plain lines),
  `internal-json` (machine-readable events, used by nix-output-monitor:
  `nix build --log-format internal-json -v |& nom --json`).

## unfree (medium, react)
"Refusing to evaluate package 'unrar' because it has an unfree license".
How do you allow it for one command, with `-f '<nixpkgs>'` and with a
flake ref?
---
- `NIXPKGS_ALLOW_UNFREE=1 nix build -f '<nixpkgs>' unrar`: old-style
  files may read the environment.
- With a flake (`nixpkgs#unrar`), evaluation is pure and can't see the
  variable, so add `--impure`: `NIXPKGS_ALLOW_UNFREE=1 nix build --impure
  nixpkgs#unrar`.
- Same pattern: `NIXPKGS_ALLOW_INSECURE=1`, `NIXPKGS_ALLOW_BROKEN=1`.
- For good: `nixpkgs.config.allowUnfree = true;` (or
  `allowUnfreePredicate`) in NixOS, `import nixpkgs { config.allowUnfree =
  true; }` in a flake, `~/.config/nixpkgs/config.nix` for old-style
  commands. The check is nixpkgs code (`check-meta.nix`), not Nix.

## lock-write-flags (medium)
`--no-write-lock-file` vs `--no-update-lock-file`?
---
Both apply when the lock is missing an entry or an input changed:
- `--no-write-lock-file`: lock in memory and go on, with a warning "not
  writing modified lock file"; flake.lock stays as it was. For read-only
  checkouts and quick tries.
- `--no-update-lock-file`: refuse, "requires lock file changes but they're
  not allowed". For CI, where the lock must already be complete.
- `--commit-lock-file`: write it and git-commit it. `--output-lock-file
  PATH` writes it elsewhere. `--recreate-lock-file` and `--update-input`
  are deprecated: use `nix flake update [INPUT]`.

## inputs-from (medium)
`nix shell nixpkgs#jq` uses the registry's latest nixpkgs, not the one your
project pins. How do you use the project's?
---
`nix shell --inputs-from . nixpkgs#jq`: the flake's inputs (`nixpkgs`,
`home-manager`...) act as registry entries for this command, so
`nixpkgs#` resolves to the revision in its flake.lock. Nothing new to
download when the project is already built, and versions match.
It gives the input itself: overlays your flake applies to it are not in it.

## pkg-src (medium)
What do you get from `nix build nixpkgs#raylib.src`, and is it a folder or a
file?
---
- The source the package's build starts from, as its authors released it,
  before any nixpkgs patch. It isn't on your disk until you ask for it.
- `fetchFromGitHub` and the like: an unpacked folder. `fetchurl`: the archive
  as downloaded, for you to unpack.
- `--no-link` leaves the path unprotected from garbage collection.
- Wrappers (`firefox`, `neovim`) have no `src`: use `firefox-unwrapped.src`.

## src-before-after (medium)
A nixpkgs package has two versions of its source. How do you get each one?
---
- **Before** nixpkgs's changes, as released: `pkg.src`, e.g.
  `nix build --inputs-from . nixpkgs#glfw.src`.
- **After** them, what the compiler sees: `srcOnly pkg`, which stops the build
  after the patch phase (`patches`, then `postPatch`):
  `nix build --inputs-from . --impure --expr 'with (builtins.getFlake
  "nixpkgs").legacyPackages.x86_64-linux; srcOnly glfw'`.
- `diff -ru` between the two shows everything nixpkgs changed. For a package
  without patches they are the same.
- Reading to learn the library: before is enough. Debugging what your program
  does: after.

## develop-env (medium)
`nix develop` flags `-i`, `-k VAR`, `-u VAR`?
---
- `-i` (`--ignore-env`): start from an empty environment; only the dev
  shell's own variables exist.
- `-k VAR` (`--keep-env-var`): with `-i`, let VAR through (repeat it:
  `-k HOME -k TERM`).
- `-u VAR` (`--unset-env-var`): keep everything except VAR.
- `nix shell` takes the same three. Legacy: `nix-shell --pure`, which keeps
  a few such as HOME and DISPLAY.

## develop-phases (hard)
How do you run a package's build phases by hand with `nix develop`?
---
- `nix develop .#pkg --unpack` (then `cd` into the source), `--configure`,
  `--build`, `--check`, `--install`, `--installcheck`: run that phase of
  the package's builder in the current directory; `--phase NAME` for any
  other (`--phase fixup`).
- Outputs go to `./outputs/out` instead of the store (`$out` points
  there), so the phases can run as you.
- Inside an interactive `nix develop`, the same is `runPhase buildPhase` or
  `genericBuild` for all of them.
- `--profile PATH` saves the environment as a profile (a GC root, reusable
  offline); `--redirect INSTALLABLE DIR` points a store path at a working
  copy.

## run-program (medium)
`nix run nixpkgs#hello -- --greeting hi`: which file runs, and what is `--`?
---
- For a package, `$out/bin/NAME` with NAME the first of `meta.mainProgram`,
  `pname`, the name without its version. A flake's `apps.<system>.<name>`
  wins over a package of the same name.
- `--` ends Nix's own options: everything after goes to the program.
  Without it, `--greeting` would be read as a Nix flag.
- A package whose binary name differs (e.g. `nixpkgs#ripgrep` runs `rg`
  through `mainProgram`); without `mainProgram` you get "unable to exec
  '.../bin/NAME': No such file or directory": use `nix shell PKG -c PROGRAM` instead.

## search-flags (medium)
How does `nix search` match, and how do you list everything, exclude
matches or script it?
---
- `nix search nixpkgs git 'frontend|gui'`: every regex must match the
  attribute path, name or description (AND); case-insensitive.
- `nix search nixpkgs ^`: every package (`^` matches at the start of
  anything, and highlights nothing, unlike `.*`).
- `-e REGEX` (`--exclude`, repeatable) drops matches.
- `--json`: `{ "legacyPackages.x86_64-linux.git": { "pname", "version",
  "description" } }`.
- It searches `packages.<system>` or, recursively where allowed,
  `legacyPackages.<system>`; nixpkgs evaluation is slow the first time,
  then cached.

## flake-prefetch-clone (hard)
`nix flake prefetch REF` vs `nix flake clone REF`?
---
- `prefetch`: download the flake's source into the store and print its
  store path and NAR hash (`--json` too), e.g. to fill in a hash or warm
  the cache before going offline.
- `clone REF --dest DIR` (`-f`): a git clone of the repository behind the
  ref (`github:owner/repo` becomes a real clone) for hacking on it.
- `nix flake prefetch-inputs` fetches all of a flake's inputs.

## json-format (medium, react)
Nix 2.35 warns "'--json' without '--json-format' is deprecated". What
changed?
---
Some commands (e.g. `nix path-info --json`) gained a second JSON layout.
`--json-format 1` keeps the old one, `--json-format 2` takes the new one;
leaving it out still gives version 1, with the warning, and will become an
error. In version 2 of `path-info`, paths sit under `"info"`, keyed by
their hash part without `/nix/store/`, and references are written the same
way. Scripts that parse `--json` should pin the version they expect.
