# Answer: Match a pattern in one field

```sh
awk '$2 ~ /^debian/' servers.txt > out.txt
```

- `~` means "matches the pattern", `!~` means "doesn't match".
- `$2 ~ /^debian/` only looks at field 2, and `^` is the start of that field.
  A bare `/debian/` tests the whole line, so it also finds the server named
  `debian-mirror` and the one that builds `debian-packages`.

**Remember:** `$2 ~ /re/` tests one column against a pattern.
