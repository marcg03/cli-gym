# Answer: Decompress a zstd file

```sh
unzstd data.csv.zst
```

- `unzstd` is `zstd -d`. The `.zst` file stays, as with compression; add
  `--rm` to delete it.
- `-o name` picks the output name.

**Remember:** `zstd -d file.zst` (= `unzstd`); the input is kept.
