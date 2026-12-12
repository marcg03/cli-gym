# Answer: Pass a few arguments at a time

```sh
xargs -n 3 < words.txt > out.txt
```

- `-n 3` runs the command with at most 3 arguments each time. With no command,
  xargs uses echo, which prints them on one line.
- `-n 1` runs the command once per word.

**Remember:** `xargs -n N` groups arguments by N.
