# Answer: Show the lines around a match

```sh
grep -C 1 ERROR server.log > out.txt
```

- `-B N` (before) shows N lines before each match, `-C N` (context) shows N lines
  on both sides.

**Remember:** `grep -B N` before, `-A N` after, `-C N` both.
