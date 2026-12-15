# Answer: Unpack only the files matching a pattern

```sh
tar -xf etc.tar --wildcards '*.conf'
```

- On extraction, member names are literal by default; `--wildcards` makes
  `*`, `?` and `[...]` patterns (quote them from the shell). `*` also matches
  `/`.

**Remember:** `--wildcards 'PATTERN'` when extracting.
