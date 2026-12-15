# Answer: Find files over a size in bytes

```sh
find data -type f -size +100c > out.txt
```

- `-size N` counts in 512-byte blocks by default: `+100` means over 51,200
  bytes. Suffixes: `c` bytes, `w` 2-byte words, `b` blocks, `k` KiB, `M` MiB,
  `G` GiB.
- Sizes are rounded up to the unit first, so `-size -1M` only matches empty
  files: anything from 1 byte up rounds to 1M.

**Remember:** No suffix = 512-byte blocks; `c` = bytes.
