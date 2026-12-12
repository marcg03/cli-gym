# Answer: Give find a date like date -d

```sh
find logs -type f -newermt "$(cat cutoff.txt)" -printf '%f\n' > out.txt
```

- `-newermt` takes a date in the same free-form words as `date -d` and `touch
  -d`: `'2026-03-01 12:00'`, `yesterday`, `'3 hours ago'`.
- `-mtime` only counts days; `-newermt` gives an exact moment.

**Remember:** `find -newermt 'DATE'` reads DATE like `date -d`.
