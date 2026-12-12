# Answer: Next month skips February

```sh
date -d "$(date -d "$1" +%Y-%m-15) +1 month" +%B
```

- date adds a month by changing the month number and keeping the day:
  January 31 + 1 month is "February 31", which rolls over to March 3. Start
  from the middle (or the 1st) of the month and the problem goes away.

**Remember:** `+1 month` keeps the day number: go from the 15th.
