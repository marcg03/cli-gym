# Landed RFCs and newer NixOS machinery

## rfc
What is a Nix RFC?
---
A design proposal for Nix, nixpkgs or NixOS (github.com/NixOS/rfcs),
discussed by a shepherd team and accepted or rejected by the steering
committee. Big changes, such as the formatter or package layout, go
through one.

## rfc42 (medium)
What is RFC 42, and how do you spot it in a NixOS module?
---
"settings": a module exposes one free-form `services.X.settings` option
that maps 1:1 to the program's config file (typed by `pkgs.formats.json/
yaml/toml/ini`), instead of one NixOS option per setting plus `extraConfig`.
Any upstream setting works without a module change.

## rfc140 (medium)
What is `pkgs/by-name` (RFC 140)?
---
The nixpkgs layout where a package lives in `pkgs/by-name/<2 letters>/
<name>/package.nix` and is added to the package set automatically, called
with `callPackage`, no line in `all-packages.nix` needed.

## rfc166 (medium)
What did RFC 166 decide?
---
An official Nix code style, enforced by `nixfmt` (formerly
nixfmt-rfc-style); nixpkgs was reformatted with it and CI checks it.

## rfc145 (hard)
What are doc comments (RFC 145)?
---
`/** ... */` comments (Markdown) right before a function or attribute,
which tools pick up as its documentation: nixpkgs' lib reference is
generated from them, and `nix repl`'s `:doc` shows them.

## rfc136 (hard)
What is the official plan for stabilizing flakes and the new CLI (RFC 136)?
---
Stabilize incrementally: first the new CLI commands that don't need
flakes, then the flake features piece by piece. Until then both stay
behind `experimental-features`.

## flake-pins (medium)
On a flake-based NixOS (24.05+), what do `<nixpkgs>` and `nixpkgs#hello`
point to?
---
The nixpkgs your system was built from: `nixpkgs.flake.setFlakeRegistry`
pins the `nixpkgs` registry entry, and `nixpkgs.flake.setNixPath` sets
`NIX_PATH=nixpkgs=flake:nixpkgs`. Both are on by default with flakes, so
`nix shell nixpkgs#x` reuses your system's packages and doesn't refetch.

## systemd-stage-1 (medium)
What changed about the initrd (stage 1) in NixOS 26.05?
---
systemd runs stage 1 by default (`boot.initrd.systemd`); the scripted
initrd is deprecated and removed after it. Shell hooks such as
`postDeviceCommands` must become `boot.initrd.systemd.services`, and
`/dev/root` no longer exists.

## nixos-rebuild-ng (medium)
What is nixos-rebuild-ng?
---
The Python rewrite of the `nixos-rebuild` shell script; the default since
NixOS 25.11. Same commands (`switch`, `boot`, `test`, `build`,
`list-generations`, `--rollback`), better errors and remote deploys.

## stc-ng (hard)
What runs when NixOS switches to a new configuration, and what changed in 25.11?
---
`switch-to-configuration` (in the system's `bin/`): it installs the boot
entry and starts, stops, restarts or reloads units by comparing the old and
new unit files. Since 25.11 only the Rust rewrite exists; the Perl one is
gone.

## perlless (hard)
What is the perlless profile?
---
`imports = [ "${modulesPath}/profiles/perlless.nix" ]` (24.05+): a NixOS
system without Perl, using `userborn` (24.11) for users
and `system.etc.overlay` for /etc. Together with `nixos-init` (25.11, a Rust
stage 1 init), NixOS can be built without any interpreter.

## build-image (medium)
How do you build a disk or VM image of a NixOS configuration (25.05+)?
---
`nixos-rebuild build-image --image-variant qemu` (or `amazon`,
`iso`, `sd-card`...): built in, from `system.build.images`, replacing most
uses of nixos-generators.

## system-nix (hard)
What is `system.nix` (26.05)?
---
A new NixOS entry point next to configuration.nix and flake.nix: a file
that pins nixpkgs itself (for example with `fetchTarball`) and returns the
system, so you can drop `nix-channel` without flakes.
`/etc/nixos/system.nix` by default.

## state-version (medium, react)
Should you bump `system.stateVersion` when upgrading NixOS?
---
No. It records the release the system was first installed with, so
modules keep data formats and paths stateful services created (databases,
home directories). Change it only after reading the release notes' migration
steps.

## ca-derivations (hard)
What are content-addressed derivations, and can you rely on them?
---
Store paths computed from the output's content instead of its inputs, so
a rebuild with identical output stops cascading rebuilds and needs no
signatures for trust. Still experimental (`ca-derivations`), not used by
nixpkgs by default.

## addressing-modes (hard)
Nix's three ways to name an output path?
---
- Input-addressed (default): hash of the derivation, i.e. the recipe and
  all inputs. Known before building; any recipe change gives a new path.
- Fixed-output: hash of the content, declared in advance (`outputHash`);
  the build gets network and must match it. Fetchers.
- Floating content-addressed (RFC 62, experimental `ca-derivations`,
  `__contentAddressed = true`): built into a temporary path, then hashed,
  self-references rewritten, and moved to a path named by the content.
  Known only after the build.

## early-cutoff (hard)
What does "early cutoff" mean with content-addressed derivations?
---
If a changed recipe still produces the same bytes (a reworded comment, a
build-only tool update), the output keeps its path, so dependents resolve
to the same inputs and are not rebuilt; the rebuild cascade stops there.
Input-addressed paths can't do this: every change ripples to everything
downstream. Only works if the build is reproducible: timestamps or random
ids in the output give a new path anyway.

## realisations (hard)
What is a realisation (build trace) in Nix?
---
For a CA derivation, the mapping `DRV^out -> /nix/store/<content path>`,
known only after a build. Caches publish realisations, signed, since you
must trust who claims recipe X gave content Y; the content path itself
verifies against its data. `nix store build-trace info
--extra-experimental-features ca-derivations INSTALLABLE` shows it (in 2.35
`nix realisation info` is a deprecated alias).
