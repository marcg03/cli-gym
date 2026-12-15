# Answer: Find who still holds deleted files

```sh
lsof -t +L1 | sort -n > out.txt
```

- A deleted file stays on disk while a process has it open; NAME ends in
  `(deleted)`. Space comes back when the last holder closes it (restart or
  reload the process, or truncate via `/proc/PID/fd/N`).
- `+L1` beats grepping for `(deleted)`: a file that still has another hard
  link was not freed, and its link count shows 1.
- The kernel keeps the inode until its link count and open count are both 0.

**Remember:** `lsof +L1`: open files with a link count below 1, that is, deleted.
