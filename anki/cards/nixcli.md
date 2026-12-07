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
