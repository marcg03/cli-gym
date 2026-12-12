# Answer: List a set's keys

```nix
builtins.attrNames (import ./data.nix)
```

- `attrNames` gives the keys, sorted alphabetically; `attrValues` the values in
  the same order.

**Remember:** `builtins.attrNames`, `attrValues` (sorted by name).
