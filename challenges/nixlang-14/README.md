# Answer: Keep matching elements

```nix
map (u: u.name) (builtins.filter (u: u.admin) (import ./data.nix))
```

- `builtins.filter pred list` keeps the elements where `pred` is true.

**Remember:** `builtins.filter`.
