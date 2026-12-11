# Answer: Find files older than two days with find

```sh
find logs -type f -mtime +1 -printf '%f\n' > out.txt
```

- find counts `-mtime` in whole 24-hour periods, rounded down: a 50-hour-old
  file is 2 days old, and `+2` means more than 2, so `-mtime +2` starts at 72
  hours. `-mtime +1` (or `-mmin +2880`) is "over 48 hours".
- Other tools read the same words exactly: `date -d '2 days ago'`, `git log
  --until='2 days ago'` and `journalctl --until '-2d'` all mean 48 hours.

**Remember:** find's `-mtime +N` means at least N+1 whole days; use `-mmin` for exact hours.
