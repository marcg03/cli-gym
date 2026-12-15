# Answer: Run a command per input line

```sh
xargs -L 1 cp < pairs.txt
```

- `-L N` uses N non-empty lines per command; `-n N` N arguments, whatever
  the lines. Here `-n 2` would work too; with a varying number of words per
  line only `-L` keeps lines together.

**Remember:** `xargs -L 1`: one command per input line.
