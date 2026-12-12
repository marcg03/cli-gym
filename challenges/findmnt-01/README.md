# Answer: Find a mount's filesystem type

```sh
findmnt -n -o FSTYPE /tmp > out.txt
```

- `findmnt` alone shows the mount tree. `-o` picks columns (`SOURCE`, `TARGET`,
  `FSTYPE`, `OPTIONS`), `-n` drops the header, `-t tmpfs` filters by type.

**Remember:** `findmnt [-n -o COLS] [path]`.
