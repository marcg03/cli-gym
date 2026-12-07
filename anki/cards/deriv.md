# Derivations

## what
What is a derivation?
---
A build recipe Nix can run: a builder program, its arguments, environment
variables, inputs (other store paths) and output names. Its output paths
are known before building, from a hash of all of that.

## drv-vs-out (medium)
What is the difference between a `.drv` file and the derivation's output?
---
Evaluating Nix code writes the recipe to `/nix/store/...-name.drv`
(`nix derivation show` prints it). Building runs it and creates the
output path(s), such as `/nix/store/...-name`. `nix-instantiate` stops at
the .drv; `nix-store --realise` / `nix-build` builds it.

## builtin
What does `builtins.derivation` need at least?
---
`name`, `system` (such as `builtins.currentSystem`) and `builder` (an
absolute path, usually bash from the store), plus `args`. Every other
attribute becomes an environment variable of the builder.

## sandbox (medium)
What does a builder see in Nix's build sandbox?
---
Only its inputs' store paths, `/build` (its working dir, `$NIX_BUILD_TOP`),
a minimal /dev and /proc, `/bin/sh`, no network (except fixed-output
derivations), `HOME=/homeless-shelter`, `PATH=/path-not-set`, and a
fixed time of 1970. So builds are reproducible.

## string-context (hard)
How does Nix know that `"${pkgs.zlib}/lib"` makes zlib a dependency?
---
Strings carry a hidden context: the store paths interpolated into them.
When a string reaches a derivation attribute, its context becomes an
input, so Nix builds it first and mounts it in the sandbox.

## runtime-deps (hard)
How does Nix find a package's runtime dependencies?
---
After the build, it scans the output for the hash parts of its inputs'
store paths. Any it finds (an rpath, a shebang, a hardcoded path) are
references, so part of the closure; the others were build-time only.

## fixed-output (medium)
What is a fixed-output derivation?
---
One that declares its output's hash in advance (`outputHash`; fetchurl,
fetchFromGitHub): it may use the network, and its path depends on the
content, not the recipe. A wrong hash fails with "hash mismatch".

## outputs (medium)
What are multiple outputs?
---
`outputs = [ "out" "dev" "lib" "doc" ];`: each is its own store path
(`$dev`...), so users take only what they need, for example headers
only at build time. `pkg.dev`, `pkg^dev` on the command line, and
`lib.getDev`/`getLib`/`getBin`.
