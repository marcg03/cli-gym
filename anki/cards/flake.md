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

## out-packages
Which commands use a flake's `packages.<system>.<name>`?
---
`nix build .#name` (builds it, `result` link), `nix run .#name` (runs
`bin/<meta.mainProgram or pname>` when there is no app), `nix shell .#name`
(puts its `bin/` on PATH), `nix profile install .#name`. With no `#name`:
`packages.<system>.default`.

## out-apps
What is a flake's `apps` output, and what runs it?
---
`apps.<system>.<name> = { type = "app"; program = "${pkg}/bin/x"; };`, an
absolute store path. `nix run .#name -- args` runs it (`nix run` alone:
`apps.<system>.default`, then `packages.<system>.default`).

## out-devshells
What is `devShells.<system>.<name>` for, and what uses it?
---
A build environment to work in, usually `pkgs.mkShell { packages = [ ... ];
}`. `nix develop .#name` enters it (`-c cmd` runs one command);
`nix print-dev-env` prints it as a script (what direnv's `use flake` loads).
With no `#name`: `devShells.<system>.default`.

## out-legacy (hard)
What is `legacyPackages`, and why does nixpkgs use it instead of `packages`?
---
Packages in nested sets (`python3Packages.requests`). `packages` must be a
flat set of derivations that `nix flake show`/`check` walk entirely; for
nixpkgs' 100,000 packages they skip `legacyPackages`. `nixpkgs#hello`
finds `legacyPackages.<system>.hello`.

## out-checks (medium)
What is `checks.<system>.<name>`, and what uses it?
---
Derivations that must build for the flake to be OK (tests, lints, NixOS VM
tests). `nix flake check` builds all of them; one is
`nix build .#checks.<system>.<name>`. CI usually runs `nix flake check`.

## out-overlays (medium)
How does a flake export an overlay, and how is it used?
---
`overlays.default = final: prev: { ... };` (no system: an overlay works
for any). Users add it with `nixpkgs.overlays = [ inputs.foo.overlays.default ];`
or `import nixpkgs { overlays = [ ... ]; inherit system; }`.

## out-nixos-modules (medium)
How does a flake export a NixOS module, and how is it used?
---
`nixosModules.default = { config, lib, pkgs, ... }: { ... };` (or a path).
Users add `imports = [ inputs.foo.nixosModules.default ];` or list it in
`nixosSystem`'s `modules`. home-manager uses `homeManagerModules` the same way.

## out-nixos-configurations (medium)
What uses `nixosConfigurations.<host>`?
---
`nixos-rebuild switch --flake .#host` (`.` alone picks the machine's
hostname), also `boot`, `test`, `build`, `build-vm`. Its system is
`nixosConfigurations.<host>.config.system.build.toplevel`, which
`nix build` can build directly.

## out-templates (medium)
What is the `templates` output?
---
`templates.<name> = { path = ./dir; description = "..."; };` copied by
`nix flake init -t flake#name` (into this folder) or `nix flake new DIR -t
...`. `nix flake init` alone uses `templates#default`.

## out-other (hard)
Which other flake outputs do tools read?
---
`homeConfigurations.<user>` (`home-manager switch --flake .#user`),
`darwinConfigurations.<host>` (`darwin-rebuild`), `bundlers` (`nix bundle`),
`hydraJobs` (Hydra CI), `lib` and anything else for your own use
(`nix flake check` warns about unknown names, nothing more).

## fragment (hard, react)
`nix build .#hello` and `nix eval .#hello` find `packages.x86_64-linux.hello`
though you never wrote the system. How?
---
Installable fragments are searched in order: for build/run/shell
`packages.<system>.X`, then `legacyPackages.<system>.X`, then `X` itself
(apps first for `nix run`, `devShells` first for `nix develop`). A full
path such as `.#checks.x86_64-linux.lint` is taken as is.

## rebuild-commands (medium)
What do `nixos-rebuild switch`, `boot`, `test`, `build`, `dry-build` and
`build-vm` do?
---
- `switch`: build, activate now, and make it the boot default.
- `boot`: boot default only, active after reboot.
- `test`: activate now, not the boot default (gone after reboot).
- `build`: build only, `result` link. `dry-build`: show what would build.
- `build-vm`: a QEMU VM of the configuration (`./result/bin/run-*-vm`).

## rebuild-remote (hard)
How do you deploy a flake's NixOS configuration to another machine?
---
`nixos-rebuild switch --flake .#host --target-host root@host` (add
`--build-host` to build elsewhere, `--sudo` (`--elevate=sudo`; older `--use-remote-sudo`)
for a non-root user). It builds, copies the closure over SSH, and
activates it there.
