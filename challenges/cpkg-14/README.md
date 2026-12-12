# Answer: A debug variant of a package

```nix
(import ./package.nix).overrideAttrs (old: {
  env.NIX_CFLAGS_COMPILE = "-g -O0";
  hardeningDisable = [ "fortify" ];
  dontStrip = true;
})
```
then `nix-build debug.nix`.

- `NIX_CFLAGS_COMPILE` adds flags to every `$CC` call, after the
  project's own; put it under `env` (newer mkDerivation). `old` gives the
  previous attributes, such as `old.buildInputs`.
- nixpkgs also has `enableDebugging pkg` for this.

**Remember:** `overrideAttrs` + `env.NIX_CFLAGS_COMPILE` + `dontStrip`.
