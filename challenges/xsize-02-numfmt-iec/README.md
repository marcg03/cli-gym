# Answer: Print byte counts the way ls -h does

```sh
numfmt --to=iec < bytes.txt > out.txt
```

- `--to=iec`: powers of 1024 with bare letters (`1.5M`), as ls, du and df
  print with `-h`. `--to=si`: powers of 1000 (`ls --si`, `du --si`, `df -H`).
  `--to=iec-i` adds the `i`: `1.5Mi`.

**Remember:** `numfmt --to=iec` = ls/du `-h` (1024); `--to=si` = `--si` (1000).
