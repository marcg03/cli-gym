# Answer: Normalize a time span

```sh
systemd-analyze timespan 150min
```

- A systemd time span is numbers with units, summed: `2h 30min`, `2h30m`,
  `1.5h`. Units: `us ms s min h d w M y` and long forms (`minutes`, `hours`).
  A bare number is seconds in most settings.
- Spans set `RuntimeMaxSec=`, `OnBootSec=`, `RestartSec=`, `journalctl
  --since=-1h30min` and the like.

**Remember:** `systemd-analyze timespan 'SPAN'`.
