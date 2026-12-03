# Flakes

## what
What is a flake?
---
A folder (usually a git repository) with a `flake.nix` that declares its
`inputs` (other flakes or sources) and `outputs` (a function of them), and
a `flake.lock` that pins every input to an exact revision and hash. Same
inputs, same result, on any machine.

## status (medium)
Are flakes a stable Nix feature?
---
No: still experimental (`experimental-features = nix-command flakes`),
though most of the ecosystem uses them. NixOS enables them only when you
ask (`nix.settings.experimental-features`).

## outputs (medium)
Name the standard flake outputs.
---
`packages.<system>.<name>`, `devShells.<system>.<name>`,
`apps.<system>.<name>`, `checks.<system>.<name>`, `formatter.<system>`,
`legacyPackages.<system>`, `nixosConfigurations.<host>`, `nixosModules.<name>`,
`overlays.<name>`, `templates.<name>`. `default` is used when no name is given.

## lock (medium)
What do `nix flake update` and `nix flake lock` do?
---
`nix flake update` moves every input (or `nix flake update NAME` one input)
to its latest revision and rewrites flake.lock. `nix flake lock` only adds
missing entries, keeping existing pins.

## follows (medium)
What does `inputs.foo.inputs.nixpkgs.follows = "nixpkgs";` do?
---
Makes foo use your nixpkgs instead of its own pinned one: one nixpkgs in
the closure, fewer downloads and evaluations, and consistent packages.

## refs (medium)
Name the common flake reference types.
---
`github:owner/repo/ref`, `gitlab:...`, `git+https://...`, `git+ssh://...`,
`git+file:///path`, `path:/path` (no git, copies everything),
`tarball+https://...`, and registry names like `nixpkgs`. Query parameters:
`?ref=`, `?rev=`, `?dir=`, `?submodules=1`.

## path-vs-git (medium, react)
A flake in a git repository ignores a new file, but `path:.` sees it. Why?
---
`.` in a git repository means `git+file:`, which copies only tracked files.
`path:` copies the whole folder. `git add` the file (staging is enough).

## pure (medium, react)
`builtins.getEnv "HOME"` returns "" and `builtins.currentSystem` is missing in
your flake. Why?
---
Flakes evaluate in pure mode: no environment, no current system, no
files outside the flake or its inputs. Pass `--impure` to allow it, or
better make the value an input or a per-system output.

## develop (medium)
What is the difference between `nix develop`, `nix shell` and `nix run`?
---
- `nix develop`: a shell with a package's build environment (from
  `devShells` or a package): compilers, inputs, `$src`, build phases.
- `nix shell pkgs#a pkgs#b`: a shell with those packages on PATH.
- `nix run pkgs#a -- args`: runs the package's program (`apps` or
  `meta.mainProgram`).

## self (medium)
What does `self` hold in a flake's outputs?
---
The flake's own outputs plus its source: `self.outPath` (the copy in the
store), `self.lastModified`, and when the git tree is clean `self.rev` and
`self.shortRev` (else `dirtyRev`, `dirtyShortRev`).

## formatter (medium)
What does `nix fmt` run?
---
The flake's `formatter.<system>` output, on the given files (or the whole
tree). Nixpkgs' official style is `nixfmt` (RFC 166); treefmt-nix wires
several formatters together.

## check (medium)
What does `nix flake check` do?
---
Evaluates every output, checks each has the right shape (packages are
derivations, nixosModules are modules...), and builds `checks.<system>.*`.
`--no-build` only evaluates.

## systems (hard)
How do flakes deal with per-system outputs without repeating them?
---
A helper that maps a function over systems:
`nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: ...)`,
`flake-utils.lib.eachDefaultSystem`, or flake-parts' `perSystem`
(a module system for flakes).

## nixosSystem (medium)
How does a flake define a NixOS machine?
---
`nixosConfigurations.HOST = nixpkgs.lib.nixosSystem { modules = [
./configuration.nix ]; specialArgs = { inherit inputs; }; };`, built with
`nixos-rebuild switch --flake .#HOST`, which uses the hostname by default.
