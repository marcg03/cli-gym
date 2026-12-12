# Answer: Find files changed after a date

```sh
find logs -type f -newermt 2026-03-01
```

- `-newermt WHEN` compares the modification time with a date, which find reads
  like `date -d`: `'2026-03-01 12:00'`, `'yesterday'`, `'2 hours ago'`.
- `-newer FILE` compares with a file's time; `! -newermt` for before.

**Remember:** `find -newermt 'DATE'`.
