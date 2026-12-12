# Answer: Insert a line before another

```sh
sed '1i name,points' scores.csv > out.txt
```

- `i TEXT` (insert) prints TEXT before the addressed line.
- With a pattern address it inserts before every matching line.
- `1i` with nothing after it is a GNU shortcut; POSIX sed wants `1i\` and the text
  on the next line.

**Remember:** `sed '1i text'` adds a first line.
