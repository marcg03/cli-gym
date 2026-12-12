# Answer: List files in natural number order with ls

```sh
ls -v frames > out.txt
```

- `ls -v` (`--sort=version`) sorts numbers inside names by value, like `sort -V`.
  Other ls sorts: `-t` time, `-S` size, `-X` extension, `-U` none, `-r`
  reverses.
- Unlike ls, find and fd don't sort: pipe them through `sort -V`.

**Remember:** `ls -v` = natural number order (`sort -V`).
