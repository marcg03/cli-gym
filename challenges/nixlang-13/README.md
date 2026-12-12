# Answer: Transform each element of a list

```nix
map (x: x * 2) (import ./data.nix)
```

- `x: x * 2` is a function. Function calls are just a space: `map f list`.
  Parentheses group arguments.

**Remember:** `map (x: ...) list`.
