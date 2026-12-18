# Answer: Find the corrupt zstd backups

```sh
for f in backups/*.zst; do zstd -tq "$f" || echo "$f"; done > out.txt
```

- `-t` decodes the whole file, checks it against the checksum zstd stores at
  the end, and throws the output away. Exit 1 and a message such as "Decoding
  error (36) : Data corruption detected" or "premature end" (truncated) on
  stderr mean damaged.
- `-t` wins over `-c`: `zstd -ct f.zst` prints no content, only
  `f.zst : 108894 bytes` (the decompressed size) on stderr.
- `zstd -l` only reads the headers, so a file damaged in the middle looks
  fine there. `gzip -t` and `xz -t` work the same way as `zstd -t`.

**Remember:** `zstd -t file.zst`: decode, discard, exit code says intact.
