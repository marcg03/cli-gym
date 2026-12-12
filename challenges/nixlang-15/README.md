# Answer: Sum a list

```nix
builtins.foldl' (acc: x: acc + x) 0 (import ./data.nix)
```

- `foldl' f start list` walks the list, carrying a value. `lib.foldl'` and
  `lib.sum` exist too. The `'` means strict, which avoids huge thunk chains.

**Remember:** `builtins.foldl' f init list`.
