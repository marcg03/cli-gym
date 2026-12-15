# Answer: Count every occurrence, not every line

```sh
grep -o GET access.log | wc -l > out.txt
```

- `-c` counts matching lines: a line with three GETs counts once. `-o` prints
  each match on its own line, so `wc -l` counts the matches.

**Remember:** `-c` counts lines; `-o | wc -l` counts matches.
