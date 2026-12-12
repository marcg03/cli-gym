# Answer: Allow only some unfree packages

```nix
nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "unrar" ];
```

- The predicate gets each unfree package and returns true to allow it.
  `lib.getName` gives the name without the version.
- `allowUnfree = true` allows everything. A list per host, merged from several
  modules, is a common pattern: an `allowUnfreeList` option feeding the predicate.
- Refused packages fail with "has an unfree license, refusing to evaluate".

**Remember:** `allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ ... ];`
