# Answer: A 5-minute limit that never hits

```ini
RuntimeMaxSec=5min
```

- In systemd time spans, `M` is a month and `m` a minute: `5M` is five months.
  `min` says it unambiguously.
- `systemd-analyze timespan 5M` shows how systemd reads it.

**Remember:** `M` = month, `m`/`min` = minute.
