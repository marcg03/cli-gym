# Answer: List the next times a calendar fires

```sh
systemd-analyze calendar --iterations=3 --base-time='2026-01-01 00:00 UTC' '*-*-1,15 12:00'
```

- `--iterations=N` shows the next N elapses, `--base-time=` counts from that
  moment instead of now.
- A list with commas (`1,15`), a range (`Mon..Fri`), a step (`0/15`): each
  field of `DayOfWeek Year-Month-Day Hour:Minute:Second` takes them.

**Remember:** `systemd-analyze calendar --iterations=N --base-time=WHEN 'EXPR'`.
