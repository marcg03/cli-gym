# Answer: Count the days between two dates

```sh
echo $(( ($(date -ud 2026-04-01 +%s) - $(date -ud 2026-02-15 +%s)) / 86400 )) > out.txt
```

- date has no difference operation: go through `%s`. Use `-u` (UTC) so a
  daylight saving change between the dates doesn't leave you an hour short
  (and integer division a day short).

**Remember:** Convert both to epoch seconds (`+%s`), subtract, divide by 86400.
