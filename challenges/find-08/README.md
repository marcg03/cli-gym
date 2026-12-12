# Answer: Find what doesn't match

```sh
find project -type f ! -name '*.log' > out.txt
```

- Tests written one after the other must all match: here, a file AND not named
  `*.log`.
- `!` (or `-not`) flips the test right after it.

**Remember:** `! -name '*.log'` excludes a pattern.
