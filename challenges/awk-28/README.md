# Answer: Drop repeated lines but keep the order

```sh
awk '!seen[$0]++' visits.txt > out.txt
```

- `seen[$0]++` returns the old count (0 the first time) and then adds one;
  `!` turns 0 into true, so only first occurrences print.
- `sort -u` loses the order; `uniq` only drops repeats that are next to each
  other.

**Remember:** `!seen[$0]++`: true only the first time.
