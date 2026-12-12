# Answer: Search a zstd file

```sh
zstdcat app.log.zst | grep ERROR > out.txt
```

- `zstdcat` is `zstd -dc`: decompress to stdout. `zstdgrep` and `zstdless`
  exist too, like `zgrep` and `zless` for gzip.
- journald and many distros' kernel modules and initrds use zstd.

**Remember:** `zstdcat file.zst` (= `zstd -dc`).
