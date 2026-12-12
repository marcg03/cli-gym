# Answer: An override that doesn't reach

```nix
stdenvNoCC.mkDerivation (finalAttrs: {
  version = "1.0";
  url = "https://example.org/tool-${finalAttrs.version}.tar.gz";
```

- With `rec { }`, `version` in the url is the recipe's own value, fixed
  before any override. `finalAttrs` is the attribute set after overrides
  (another fixed point), so overrideAttrs reaches everything that reads it.
- Nixpkgs prefers `finalAttrs` over `rec` in new packages for this reason.

**Remember:** `mkDerivation (finalAttrs: { ... })`, not `rec { }`.
