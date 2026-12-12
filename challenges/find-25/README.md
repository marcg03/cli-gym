# Answer: Find files changed in the last hour

```sh
find logs -type f -mmin -60
```

- `-mmin N` counts minutes, `-mtime N` days (24-hour periods). `-N` less than,
  `+N` more than, `N` exactly. `-amin`/`-atime` and `-cmin`/`-ctime` do the same
  for access and status change.

**Remember:** `find -mmin -60`.
