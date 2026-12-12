# Answer: Count repeated lines

```sh
uniq -c events.txt > out.txt
```

- `-c` (count) puts the number of repeats before each line, padded with spaces.

**Remember:** `uniq -c` counts each line.
