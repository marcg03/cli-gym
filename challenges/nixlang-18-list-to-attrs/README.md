# Answer: Build a set from a list

```nix
builtins.listToAttrs (map (n: { name = n; value = "/home/${n}"; }) users)
```

- `listToAttrs` takes `{ name; value; }` pairs. `lib.genAttrs users (n: ...)`
  is the shortcut.

**Remember:** `listToAttrs [ { name; value; } ]`, `lib.genAttrs`.
