# Answer: Restart a service when it crashes

```ini
[Service]
Restart=on-failure
```

- `Restart=on-failure` restarts after a crash or non-zero exit, `always` after
  any exit. `RestartSec=5` waits between tries.

**Remember:** `Restart=on-failure`.
