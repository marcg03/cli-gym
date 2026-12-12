# Answer: Extend an extensible set

```nix
(import ./config.nix).extend (final: prev: { port = 8443; })
```

- `lib.makeExtensible (self: { ... })` returns the fixed point plus an
  `extend` function that takes an overlay and returns a new extensible set.
- The same shape is everywhere: `pkgs.extend`, `lib.extend`,
  `python3.pkgs.overrideScope`, nixpkgs' `overlays`.

**Remember:** `set.extend (final: prev: { ... })`.
