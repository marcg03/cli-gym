# Answer: Add a package with an overlay

```nix
final: prev: {
  greet = prev.hello;
}
```

- An overlay is a function of two package sets: `prev`, nixpkgs before this
  overlay, and `final`, nixpkgs after all overlays. What it returns is merged in.
- Apply them with `import nixpkgs { overlays = [ ... ]; }` or, in NixOS,
  `nixpkgs.overlays = [ ... ];`.

**Remember:** `final: prev: { name = ...; }`.
