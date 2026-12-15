# Answer: Let tar pick the compression from the name

```sh
tar -caf proj.tar.xz proj
```

- `-a` picks the compressor from the archive name: `.gz` gzip, `.bz2` bzip2,
  `.xz` xz, `.zst` zstd, `.lz4`... Explicit: `-z` gzip, `-j` bzip2, `-J` xz,
  `--zstd`.
- Reading needs no flag: `tar -xf any.tar.xz` detects the compression.

**Remember:** `tar -a` (`--auto-compress`): by suffix.
