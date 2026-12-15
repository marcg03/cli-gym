# Answer: Insert a file's contents after a line

```sh
sed '/<!-- footer -->/r footer.html' page.html > out.txt
```

- `r FILE` queues the file to be printed after the current line (a missing
  file is silently ignored). `R FILE` inserts one line of FILE each time.

**Remember:** `r FILE`: append FILE after the line.
