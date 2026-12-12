# Answer: Find files under a size with find

```sh
find files -type f -size -1048576c        # or: -size -1024k
```

- find rounds a file's size *up* to the unit before comparing: with `-size -1M`
  every non-empty file under a MiB counts as 1M, which isn't less than 1, so only
  empty files match. Pick a small unit: `c` (bytes) or `k`.
- Units in find: `c` bytes, `k` KiB, `M` MiB, `G` GiB, and the default `b` is
  512-byte blocks.

**Remember:** `find -size -1M` matches only empty files: sizes round up; use `c` or `k`.
