# Answer: Make an emptied log start over

```sh
./server.sh >> app.log 2>&1 &      # in start.sh: append
```

- Emptying a file (`: > app.log`, `truncate -s 0`) changes its size, not the position
  in the server's open file. With `>`, the next line is written at the old position,
  and the kernel fills the gap before it with a hole that reads as NUL bytes.
- `ls -l` then shows the old size but `du` only a few KiB: a hole takes no disk space.
- `>>` opens with `O_APPEND`: before every write the kernel moves to the current end
  of the file, so after emptying that is 0.
- This is what logrotate's `copytruncate` does, so it needs programs that append. The
  usual rotation renames the file and tells the program to open a new one.

**Remember:** a log that something else empties must be opened with `>>`.
