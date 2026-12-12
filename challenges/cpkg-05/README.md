# Answer: A build tool: nativeBuildInputs

```nix
nativeBuildInputs = [ pkgs.pkg-config ];
```

- `nativeBuildInputs`: tools that run during the build (pkg-config, cmake,
  meson, makeWrapper). `buildInputs`: what the result links against.
  They differ when cross-compiling, and keep runtime closures small.
- pkg-config's setup hook adds each buildInput's `lib/pkgconfig` to
  `PKG_CONFIG_PATH`: that is how it finds zlib.

**Remember:** tools that run at build time → `nativeBuildInputs`.
