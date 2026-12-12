# Answer: Translate a cron schedule to OnCalendar

```sh
Mon..Fri *-*-* 02:30:00        # or: Mon-Fri 02:30
```

- cron is `minute hour day-of-month month day-of-week`, smallest first.
  OnCalendar is `[weekday] year-month-day hour:minute:second`, largest first.
- Ranges are `1-5` in cron and `Mon..Fri` in systemd (`Mon-Fri` is accepted).
  `systemd-analyze calendar 'Mon-Fri 2:30'` prints the normalized form and the next
  time it fires.

**Remember:** cron `m h dom mon dow`; OnCalendar `DOW Y-M-D H:M:S`; check with `systemd-analyze calendar`.
