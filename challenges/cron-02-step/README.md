# Answer: Run a job every 15 minutes

```
crontab -e
*/15 * * * * /usr/local/bin/sync
```

- `*/15` = every 15th value (0, 15, 30, 45). `15 * * * *` would mean once an
  hour at minute 15, a common slip. Lists and ranges: `0,30`, `9-17`.

**Remember:** `*/N` steps; `N` alone is one fixed value.
