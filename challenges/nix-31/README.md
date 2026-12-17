# Answer: Let identical results share a store path

```sh
# in greeting's derivation { ... }:
    __contentAddressed = true;
    outputHashMode = "recursive";
    outputHashAlgo = "sha256";
# then
nix build --extra-experimental-features ca-derivations -f . v1 v2 --no-link --print-out-paths
```

- Normal (input-addressed) paths hash the recipe: any change, even a comment, gives a new path, and every dependent is rebuilt.
- Floating content-addressed: Nix builds into a temporary path, hashes the result, rewrites self-references and moves it to a path named by the content. Two recipes that produce the same bytes end up at one path, and a dependent built on one is reused for the other ("early cutoff").
- Unlike a fixed-output derivation, you don't state the hash in advance, and the build gets no network.
- Which recipe produced which path is recorded as a realisation (build trace): `nix store build-trace info --extra-experimental-features ca-derivations -f . v2` (the older name, `nix realisation info`, still works as a deprecated alias).
- Still experimental in Nix 2.35 (RFC 62); nixpkgs doesn't use it by default.
- Userspace: Nix (the daemon) computes paths; the kernel isn't involved.

**Remember:** `__contentAddressed = true` (with `outputHashMode`, `outputHashAlgo`, experimental `ca-derivations`) names the output by its content after the build: identical results share one path.
