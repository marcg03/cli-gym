# Answer: A nested package the search misses

```nix
games = {
  recurseForDerivations = true;
  chess = ...;
};
```

- In `legacyPackages`, `nix search` lists the derivations at the top and enters
  a nested set only if it says `recurseForDerivations = true`. Otherwise it
  skips the set without a word.
- nixpkgs marks its sets this way with `lib.recurseIntoAttrs { ... }`, which
  adds that attribute. Sets it leaves unmarked are missing from searches.
- Building needs no mark: `nix build` just follows the dots.

**Remember:** not found by search does not mean not there.
