# Answer: Keep the first bytes

```sh
head -c 16 blob.bin > out.bin
```

- `-c` counts bytes, not characters (`K`, `M` suffixes work: `-c 1K`).
  `tail -c N` takes the last N bytes; `tail -c +N` starts at byte N.

**Remember:** `head -c N`: bytes; `-c -N`: all but the last N.
