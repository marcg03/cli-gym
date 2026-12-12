# Answer: Keep only some attributes

```nix
lib.filterAttrs (name: value: value.enable) services
```

- `lib.filterAttrs`, `lib.mapAttrsToList (n: v: ...)` (set to list), and
  `lib.attrsets` hold the set tools.

**Remember:** `lib.filterAttrs`, `lib.mapAttrsToList`.
