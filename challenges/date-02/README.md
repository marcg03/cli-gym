# Answer: Work out a date from today

```sh
date -d '+100 days' +%F > out.txt
```

- `-d` takes a date in words instead of now: `tomorrow`, `next friday`,
  `2 weeks ago`, `2026-03-01 + 1 month`.

**Remember:** `date -d 'when' +FORMAT`.
