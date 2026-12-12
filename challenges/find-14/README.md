# Answer: Find files older than some days

```sh
find logs -name '*.log' -mtime +30 > out.txt
```

- `-mtime N` counts whole days, rounded down: `+30` means 31 days or more, so a
  file 30.5 days old is not included. `-mmin` counts minutes, `-atime`/`-ctime`
  access and change times.

**Remember:** `-mtime +N` (whole days, rounded down), `-mmin`.
