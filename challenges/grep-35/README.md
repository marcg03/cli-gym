# Answer: Drop lines that only look empty

```sh
grep -v '^[[:space:]]*$' list.txt > out.txt
```

- `^$` only catches truly empty lines. A line of spaces, a tab, or a lone
  `\r` from a Windows editor looks empty on screen but has characters in it.
- `[[:space:]]` is space, tab, `\r`, newline, vertical tab and form feed.
  `^[[:space:]]*$` is a line holding nothing else, empty lines included.
- `cat -A list.txt` shows what is really there: `^I` is a tab, `^M` a `\r`,
  `$` the line end.
- In GNU grep `\s` means the same (`grep -v '^\s*$'`), but it is not POSIX.

**Remember:** `^[[:space:]]*$` catches lines that only look empty: spaces, tabs, `\r`.
