# Answer: Turn a timestamp into a date

```sh
date -u -d "@$(cat stamp.txt)" '+%F %T' > out.txt
date -u -d @1700000000 '+%F %T'
```

- Logs often store seconds since 1970. `@N` reads them. `-u` prints in UTC
  instead of the local time zone.

**Remember:** `date -d @SECONDS`, `-u` for UTC.
