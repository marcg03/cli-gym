# Answer: Read a timestamp the systemd way

```sh
systemd-analyze timestamp '2026-01-31 14:05 UTC'
```

- A systemd timestamp: `[Weekday] YYYY-MM-DD [HH:MM[:SS]] [timezone]`, or
  `now`, `today`, `yesterday`, `tomorrow`, `+3h`, `-2d 5min`, `3h ago`,
  `@1769868300`. A missing time is 00:00:00, a missing zone the local one.
- `journalctl --since/--until`, `systemctl list-timers` and `timedatectl
  set-time` read this grammar.

**Remember:** `systemd-analyze timestamp 'WHEN'`.
