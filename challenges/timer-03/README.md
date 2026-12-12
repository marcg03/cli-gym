# Answer: Schedule a job with a timer

```ini
[Timer]
OnCalendar=*-*-* 02:00:00

[Install]
WantedBy=timers.target
```

- A timer `X.timer` starts `X.service`. `OnCalendar=` is wall-clock time,
  `OnBootSec=`/`OnUnitActiveSec=` are relative. `Persistent=true` catches up on
  runs missed while off.
- Enable the timer, not the service.

**Remember:** `[Timer] OnCalendar=`, `WantedBy=timers.target`.
