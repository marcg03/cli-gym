# Answer: Add list entries only if

```nix
lighthouses = lib.optionals (!isLighthouse) [ "10.200.0.1" ];
```

- `optionals cond list` is `list` or `[ ]`; `optional cond x` wraps a single
  element. `optionalString` and `optionalAttrs` do the same for strings and sets.
- They are plain values, usable anywhere. `mkIf` only works on module options,
  and leaves the option undefined instead of empty.

**Remember:** `lib.optionals cond [ ... ]`.
