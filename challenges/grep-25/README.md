# Answer: Search for text that starts with a dash

```sh
grep -e --force cmds.txt > out.txt
```

- The quotes are gone by the time grep runs: it sees `--force` and takes it
  for an option. `-e` says "the next word is a pattern"; `--` ends the
  options, so everything after is a pattern or a file.
- `-e` also lets you give several patterns: `grep -e a -e b`.

**Remember:** `grep -e PATTERN` or `grep -- PATTERN`.
