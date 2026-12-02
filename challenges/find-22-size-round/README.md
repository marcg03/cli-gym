# Answer: Find files under a size

```sh
find files -type f -size -1048576c > out.txt      # or -size -1024k
```

- `-size` rounds each file *up* to the unit first: with `-size -1M`, a 10 KiB
  file counts as 1M, which is not less than 1, so only empty files match. Use
  a smaller unit, or `c` for bytes.

**Remember:** `-size -1M` = empty only; use `c` or `k`.
