# Answer: Match a pattern in one field

```sh
awk '$2 ~ /^web/' hosts.txt > out.txt
```

- `~` means "matches the pattern", `!~` means "doesn't match".
- `$2 ~ /^web/` only looks at field 2, and `^` is the start of that field, not of
  the line. A bare `/^web/` tests the whole line (`$0`), so it finds host names.

**Remember:** `$2 ~ /re/` tests one column against a pattern.
