# Answer: Compress harder

```sh
zstd -19 dump.sql
```

- Levels go from 1 (fast) to 19; the default is 3. `--ultra -22` unlocks 20 to
  22, which need much more memory to decompress. `--fast=N` goes below 1.
- Decompression speed barely depends on the level: high levels cost time once,
  at compression.

**Remember:** `zstd -19`, up to `--ultra -22`; default 3.
