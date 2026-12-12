# Answer: Sort sizes like 2K and 1G

```sh
sort -h sizes.txt > out.txt
```

- `-h` (human numeric) understands the K, M, G suffixes, so `900K` comes before
  `1.2M`. `-n` would only see 900 and 1.2.
- A classic pairing: `du -sh * | sort -h`.

**Remember:** `sort -h` sorts human-readable sizes.
