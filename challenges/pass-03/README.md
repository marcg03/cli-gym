# Answer: Generate a password

```sh
pass generate -n web/forum 24
```

- `-n` (`--no-symbols`) keeps to letters and digits, for sites that reject
  symbols. The default length is 25.
- `-c` copies it to the clipboard instead of printing; `-i` replaces only the
  first line of an existing entry and keeps the rest.

**Remember:** `pass generate [-n] name length`.
