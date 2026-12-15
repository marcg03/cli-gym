# Answer: Get the ISO week number of a date

```sh
date -d 2027-01-01 +%V > out.txt
```

- `%V` is the ISO week (weeks start Monday; week 1 holds the first
  Thursday), so 2027-01-01, a Friday, is in week 53 of ISO year 2026 (`%G`).
  `%U` (Sunday start) and `%W` (Monday start) count from the year's first
  such day and give 00 here.

**Remember:** `%V`: ISO week (with `%G`, the ISO year).
