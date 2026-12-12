# Answer: Compress a file with zstd

```sh
zstd --rm big.log
```

- Unlike gzip and xz, zstd keeps the original by default: `zstd file` writes
  `file.zst` next to it. `--rm` deletes the source once the output is written.
- `-T0` compresses on every core; the default level is 3.

**Remember:** zstd keeps the source; `zstd --rm file` replaces it.
