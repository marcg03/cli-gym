# Answer: Print the date your way

```sh
date '+%Y-%m-%d %H:%M' > out.txt     # or: date '+%F %R'
```

- `+FORMAT` prints what you ask: `%Y` year, `%m` month, `%d` day, `%H:%M:%S`
  time, `%A` weekday, `%s` seconds since 1970. `%F` is `%Y-%m-%d`.

**Remember:** `date +%F`.
