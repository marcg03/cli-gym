# Answer: Act on lines that don't match

```sh
sed '/^#\|^$/!s/^/# /' site.conf > out.txt
```

- `!` after an address (or range) inverts it: `/^#/!d` keeps only comments,
  `1!G` runs G on every line but the first.
- `\|` is alternation in a basic regex (GNU); with `-E` write `/^#|^$/!`.

**Remember:** `ADDRESS!cmd`: run cmd where the address doesn't match.
