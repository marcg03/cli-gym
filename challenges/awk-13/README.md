# Answer: Match a pattern in one field

```sh
awk '$1 ~ /^web/' hosts.txt > out.txt
```

- `~` means "matches the pattern", `!~` means "doesn't match".
- `$1 ~ /^web/` only looks at field 1, so `web` elsewhere on the line doesn't count.

**Remember:** `$1 ~ /re/` tests one column against a pattern.
