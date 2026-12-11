# Answer: Match at the start of a line

```sh
grep '^#' settings.conf > out.txt
```

- In a pattern, `^` means "start of the line", so `^#` only matches a `#` that is
  the very first character.
- Quote patterns with special characters (`'^#'`) so the shell passes them to grep
  unchanged.
- `grep -x '#.*'` gives the same lines: `-x` makes the pattern match the whole
  line, so it is anchored at both ends. `^` anchors only the start.

**Remember:** `^` anchors a pattern to the start of the line.
