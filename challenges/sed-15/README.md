# Answer: Add a line after another

```sh
sed '/^\[server\]/a timeout = 30' server.ini > out.txt
```

- `a TEXT` (append) prints TEXT after the addressed line.
- `[` and `]` are special in patterns (a character class), so escape them to match
  them literally.

**Remember:** `sed '/line/a text'` adds a line after it.
