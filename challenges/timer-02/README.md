# Answer: Read a calendar expression

```sh
systemd-analyze calendar weekly | sed -n 's/.*Normalized form: //p' > out.txt
```

- `OnCalendar=` takes `DayOfWeek Year-Month-Day Hour:Minute:Second`, with `*` for
  any: `*-*-* 03:30:00` is daily at 3:30. Shortcuts: `hourly`, `daily`, `weekly`.
- `systemd-analyze calendar EXPR` shows the normalized form and the next time it
  matches. Test every expression this way.

**Remember:** `systemd-analyze calendar 'expr'`.
