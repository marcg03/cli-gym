# Answer: Change a package's build options

```nix
final: prev: {
  pass = prev.pass.override {
    waylandSupport = true;
    x11Support = false;
  };
}
```

- `override` changes the arguments the package function was called with:
  dependencies and feature flags like `waylandSupport`. nixpkgs' own
  `pass-wayland` is exactly this override.
- `overrideAttrs` changes the derivation itself: `src`, `patches`, `doCheck`,
  `buildInputs`.
- `pass.withExtensions (exts: [ exts.pass-otp ])` is a third, package-specific
  helper, like `python3.withPackages`.

**Remember:** arguments = `override`, attributes = `overrideAttrs`.
