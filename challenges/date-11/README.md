# Answer: Add days to a date and time

```sh
date -u -d '2026-03-10 09:30 3 days' '+%F %T' > out.txt
```

- `date -u -d '2026-03-10 09:30 +3 days'` prints `2026-03-11 06:30:00`:
  the parser takes `+3` as the zone UTC+3 and `days` alone as one day.
- `+3 days` is fine after a bare date (`2026-03-10 +3 days`), where no time
  of day precedes it. `date --debug -d ...` shows how the string was parsed.
- All userspace: GNU's date parser (shared by touch -d, find -newermt).

**Remember:** After a time of day, `+N` in `date -d` is read as a time zone: write `3 days`, not `+3 days`.
