# Legacy vs new Nix CLI

## profiles
Legacy `nix-env` commands for a profile, in the new CLI?
---
| Legacy | New |
|---|---|
| `nix-env -iA nixpkgs.hello` | `nix profile add nixpkgs#hello` (older Nix: `install`) |
| `nix-env -q` | `nix profile list` |
| `nix-env -e hello` | `nix profile remove hello` |
| `nix-env -u` | `nix profile upgrade --all` |
| `nix-env --list-generations` | `nix profile history` |
| `nix-env --rollback` | `nix profile rollback` |
| `nix-env --delete-generations old` | `nix profile wipe-history` |

Don't mix them on one profile: once `nix profile` has used a profile,
`nix-env` refuses it.

## build-shell
`nix-build`, `nix-shell -p`, `nix-shell` in the new CLI?
---
`nix-build -A hello` → `nix build .#hello` (or `-f . hello`). `nix-shell -p
hello` → `nix shell nixpkgs#hello`. `nix-shell` (shell.nix, build env) → `nix
develop`. `nix-shell --run cmd` → `nix develop -c cmd` or `nix shell ... -c
cmd`. `nix run nixpkgs#hello` has no legacy twin.

## shell-vs-shell (medium, react)
`nix-shell -p hello` vs `nix shell nixpkgs#hello`: what differs?
---
`nix-shell -p` starts bash inside the *build* environment of a dummy package:
stdenv, a compiler, hooks, `$out` and such set. `nix shell` only adds the
packages' `bin/` to PATH in your current shell type. The build environment is
`nix develop`.

## store
`nix-store` commands in the new CLI?
---
| Legacy | New |
|---|---|
| `nix-store --gc` | `nix store gc` |
| `nix-store --gc --print-dead` | `nix store gc --dry-run` |
| `nix-store --delete p` | `nix store delete p` |
| `nix-store --optimise` | `nix store optimise` |
| `nix-store --verify --check-contents` | `nix store verify --all` |
| `nix-store --repair-path p` | `nix store repair p` |
| `nix-store -qR p` | `nix path-info -r p` |
| `nix-store -q --tree` / `--referrers` | `nix why-depends a b` (no referrers twin) |
| `nix-store -r drv` | `nix build drv^*` |
| `nix-store -l p` | `nix log p` |
| `nix-store --dump` | `nix store dump-path` |

## gc-generations (medium, react)
`nix store gc` freed almost nothing, but `nix-collect-garbage -d` frees a lot.
Why?
---
`-d` deletes all old generations of every profile first, then collects. `nix
store gc` is only `nix-store --gc`: old generations are roots, so what they
use stays. New-CLI way: `nix profile wipe-history` (per profile; NixOS system
generations need `nix-env -p /nix/var/nix/profiles/system --delete-generations
old` or `nix-collect-garbage -d`), then `nix store gc`.

## eval
`nix-instantiate` in the new CLI?
---
`nix-instantiate --eval --strict --json -E 'expr'` → `nix eval --json --expr
'expr'` (strict always). `--eval file.nix -A x` → `nix eval -f file.nix x`.
`nix-instantiate file.nix` (make a .drv) → `nix eval --raw -f file.nix
x.drvPath` or `nix derivation show`. `nix repl` covers `nix repl '<nixpkgs>'`
with `nix repl -f '<nixpkgs>'`.

## pure (medium, react)
Why does `nix eval --expr 'import <nixpkgs> {}'` fail when nix-instantiate
works?
---
The new CLI evaluates in pure mode: no `NIX_PATH` lookups, no `getEnv`, no
`currentSystem`, no unlisted absolute paths. Add `--impure`, or use a flake
ref: `nix eval nixpkgs#hello.version`.

## hashes-fetch
`nix-hash`, `nix-prefetch-url` in the new CLI?
---
`nix-hash --type sha256 --base32 dir` → `nix hash path --base32 dir`; for a
file, `nix hash file`. Converting formats: `nix hash convert --to sri`.
`nix-prefetch-url url` → `nix store prefetch-file url` (prints an SRI hash;
`--unpack` like `nix-prefetch-url --unpack`).

## channels-copy
`nix-channel`, `NIX_PATH`, `nix-copy-closure` in the new CLI?
---
Channels → flake inputs locked in `flake.lock`, and `nix registry` maps names
like `nixpkgs` to refs. `nix-copy-closure --to host p` → `nix copy --to
ssh://host p`. `nix-store --export`/`--import` → `nix copy --to file://...` or
`nix nar`.

## names-differ (hard, react)
Attribute paths in the two CLIs?
---
Legacy takes `-A attr` on a file, or `nixpkgs.hello` with a channel name in
front (`nix-env -iA nixpkgs.hello`). New takes an installable: flake ref,
`#`, attribute: `nixpkgs#hello`, `.#packages.x86_64-linux.hello`, or `-f
file.nix hello`. `nix-env -i hello` (no `-A`) matches by name and is slow and
ambiguous.
