# Answer: Compress a file

```sh
gzip big.log
```

- `gzip file` writes `file.gz` and deletes the original. `-k` keeps it.
- `gunzip file.gz` (or `gzip -d`) reverses it.

**Remember:** `gzip file`, `gunzip file.gz`.
