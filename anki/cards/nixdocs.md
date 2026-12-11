# Documentation on NixOS

## options
Which `documentation.*` options does NixOS have?
---
`documentation.enable` (all), `.man.enable` (man and man pages), `.info.enable`
(info and info pages), `.doc.enable` (/share/doc), `.dev.enable` (developer
docs), `.nixos.enable` (the NixOS manual and configuration.nix(5)).

## outputs (medium)
Why do man pages appear on NixOS only for some packages?
---
Packages put pages in separate outputs (`man`, `info`, `doc`, `devman`).
NixOS installs the `man` and `info` outputs of what is in
`environment.systemPackages` (`environment.extraOutputsToInstall`), not for
packages used only in a nix-shell or by services.

## man-cache (medium, react)
On NixOS, `apropos` says nothing appropriate for everything. Fix?
---
`documentation.man.cache.enable = true;` (formerly `generateCaches`): the
index is then built with the system. Running mandb can't, the store is
read-only.

## man-pages (medium, react)
On NixOS, `man 3 printf` has no entry. Fix?
---
Add `pkgs.man-pages` (and `pkgs.man-pages-posix`) to
`environment.systemPackages`; `documentation.dev.enable` adds packages'
developer pages.

## coreutils-man (hard)
Why does nixpkgs' `coreutils` have no man pages, and where are they?
---
The default `coreutils` drops them to stay small; `coreutils-full` has them.
NixOS installs coreutils-full, so `man ls` works there.

## configuration-nix
Where are all NixOS options documented on the machine?
---
`man configuration.nix` (section 5), and `nixos-help` for the manual, with
`documentation.nixos.enable` (on by default).
