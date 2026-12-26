# Answer: Exclude two patterns

```sh
find src -type f ! \( -name '*.o' -o -name '*.log' \) > out.txt
```

- `a.o` isn't a `.log` file, so "not .o, or not .log" is true for it, and for
  every other name.
- "Neither" is not (A or B), which is the same as not A and not B:
  `! -name '*.o' ! -name '*.log'`.

**Remember:** neither A nor B: `! \( A -o B \)` or `! A ! B`, never `! A -o ! B`.
