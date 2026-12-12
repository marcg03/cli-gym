# Answer: Find a filesystem's type

```sh
df --output=fstype . | tail -n 1 > out.txt     # or read it from df -T .
```

- `-T` adds a type column. `--output=` picks columns: `source`, `fstype`,
  `size`, `used`, `avail`, `pcent`, `target`.

**Remember:** `df -T`, `df --output=...`.
