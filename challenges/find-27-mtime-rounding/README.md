# Answer: find -mtime +1 misses a file

```sh
find logs -type f -mtime +0
```

- find drops the fraction of days: `-mtime +1` means at least 2 whole days old,
  so 36 hours (1.5 days, counted as 1) doesn't match. `+0` means more than 24
  hours. `-mmin +1440` says the same in minutes.

**Remember:** `-mtime +N` means at least N+1 whole days: `+0` is over a day.
