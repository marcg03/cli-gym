# Answer: Find the damaged archive

```sh
for f in archive/*.gz; do gzip -t "$f" 2>/dev/null || echo "$f"; done > out.txt
```

- `-t` decompresses in memory and checks the CRC and length; `-tv` names
  each file with OK. `xz -t`, `zstd -t`, `bzip2 -t` do the same.

**Remember:** `gzip -t`: test integrity, exit 1 if bad.
