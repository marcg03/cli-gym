# Answer: One or more: extended patterns

```sh
grep -oE '[0-9]+' prices.txt > out.txt
```

- `-E` turns on extended patterns, where `+` means "one or more of the thing before".
  So `[0-9]+` is a whole number, however long.
- Extended patterns also give `?` (optional), `{3}` (exactly 3), `|` and `(...)`
  without backslashes.

**Remember:** `grep -E '[0-9]+'` matches whole numbers.
