# Answer: Sort processes by two keys

```sh
ps -C hog,cache -o comm=,rss= --sort=comm,-rss > out.txt
```

- `--sort` (BSD `k`) takes a comma list of keys: `-` for decreasing, `+` or
  nothing for increasing. Keys are format keywords and needn't be shown.
- `sort -k1,1 -k2,2nr` on the output gives the same, but ps sorts on the real
  numbers, whatever the columns look like.

**Remember:** `ps --sort=key,-key`.
