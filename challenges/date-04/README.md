# Answer: Turn a date into a timestamp

```sh
date -d "$(cat when.txt)" +%s > out.txt
date -d '2031-05-17 08:30 UTC' +%s
```

- `+%s` prints seconds since 1970-01-01 UTC: easy to subtract and compare.

**Remember:** `date -d 'date' +%s`.
