# Derivations

## what
What is a derivation?
---
A build recipe Nix can run: a builder program, its arguments, environment
variables, inputs (other store paths) and output names. Its output paths
are known before building, from a hash of all of that.

## as-a-set (medium)
In the Nix language, what kind of value is a derivation, and how does Nix tell
it from any other value of that kind?
---
An attribute set, marked by `type = "derivation"`. That is why you can go on
with dots: `nixpkgs#hello.src`, `hello.name`, `hello.meta`. A set without the
mark is just a set, such as `python3Packages`: you can look inside it, not build
it.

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

## fod-stale-hash (medium, react)
You changed a fetcher's URL (or an image digest) but kept the old hash. The
build succeeds instantly with the old content. Why?
---
A fixed-output path depends only on its name and declared hash, not on the
URL or the fetch command: same name, same hash, same store path. That path
is already valid, so Nix never runs the new fetch. Whenever the source
changes, replace the hash with `lib.fakeHash` (or `""`), build, and copy the
real hash from the "hash mismatch ... got:" error, or prefetch it.

## fod-vs-ca (hard)
Fixed-output derivation vs content-addressed derivation?
---
- Fixed-output: you state the output hash in advance (fetchers); the build
  gets network, and Nix fails it if the result differs. Stable since
  forever.
- Content-addressed (experimental `ca-derivations`, `__contentAddressed =
  true`): no hash given; Nix builds normally (no network), then names the
  output by its actual content, so identical rebuilds share a path and
  stop rebuild cascades.
Both have content-based output paths; only FODs know the hash beforehand.

## pull-image (medium)
How do you get a Docker image as a Nix build result?
---
`dockerTools.pullImage { imageName = "nginx"; imageDigest =
"sha256:..."; hash = "sha256-..."; finalImageTag = "1.27"; }`: a
fixed-output derivation that runs `skopeo copy` and outputs a
`docker-archive` tarball (`docker-image-nginx-1.27.tar`). Load it with
`docker load` / `podman load -i`, or use it as `fromImage` of
`dockerTools.buildImage`. The digest pins the manifest, the hash the
tarball; `os`, `arch` choose the platform. `nix-prefetch-docker
--image-name nginx --image-tag 1.27` prints all four attributes.
