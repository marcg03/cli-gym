# Flake registry

## what
What is the flake registry?
---
A table mapping short flake names to real flake references, such as
`nixpkgs` to `github:NixOS/nixpkgs/nixpkgs-unstable`. Commands look up
indirect references (`nixpkgs#hello`) in it.

## indirect (medium)
What is an indirect flake reference?
---
A reference by registry name: `nixpkgs`, `flake:nixpkgs`, or with a branch
or revision, `nixpkgs/nixos-24.05`, `nixpkgs/<rev>`. It means nothing until
the registry resolves it.

## layers
Which registries are there, in lookup order?
---
`--override-flake` on the command line, then user
(`~/.config/nix/registry.json`), system (`/etc/nix/registry.json`, from
NixOS), then global (downloaded). The first match wins.

## global (medium)
Where does the global registry come from?
---
The `flake-registry` setting, by default
`https://channels.nixos.org/flake-registry.json`, downloaded and cached
like a tarball. Setting it to an empty string turns it off.

## unpinned (medium, react)
Why does `nix run nixpkgs#hello` sometimes download a fresh nixpkgs?
---
Nothing pins `nixpkgs`, so the global registry sends it to the
`nixpkgs-unstable` branch, and the branch is refetched once the cached copy
is older than `tarball-ttl` (3600 s by default).

## lock-wins (medium)
A flake input is `inputs.nixpkgs.url = "nixpkgs";`. Does changing the
registry change what the flake builds?
---
No: the registry is only read when the input is locked. After that
`flake.lock` pins it; only `nix flake update` (or a new lock) consults the
registry again.

## nixos-pin (medium)
How does NixOS pin `nixpkgs` in the registry?
---
`nix.registry.<name>.flake = inputs.<name>;` writes it to
`/etc/nix/registry.json`. Since 24.05, flake-built systems do it for
`nixpkgs` by default (`nixpkgs.flake.setFlakeRegistry`), and
`nixpkgs.flake.setNixPath` points `<nixpkgs>` at the same source.
