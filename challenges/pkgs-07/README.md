# Answer: Change a package's attributes

```nix
(pkgs.callPackage ./tool.nix { }).overrideAttrs { version = "2.0"; }
```

- `overrideAttrs` changes what is passed to `mkDerivation` (version, src,
  patches, doCheck...); it also takes `(old: { ... })` to build on old values.
- `.override` changes the function's arguments (dependencies, feature flags).
- Because tool.nix reads `finalAttrs.version`, the url follows.

**Remember:** `.overrideAttrs` = mkDerivation attributes; `.override` = inputs.
