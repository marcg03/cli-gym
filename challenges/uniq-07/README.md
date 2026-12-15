# Answer: Keep every copy of the repeated lines

```sh
uniq -D hits.txt > out.txt
```

- `-d` prints one copy of each repeated line, `-D` all copies, `-u` only lines
  that aren't repeated. `--group` prints everything with blank lines between
  groups.

**Remember:** `uniq -D`: all copies of repeated lines.
