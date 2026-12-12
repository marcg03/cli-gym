# Answer: Run a command later

```sh
systemd-run --unit=later --on-active=60 touch /run/later.done
```

- `--on-active=60` creates a transient timer `later.timer` with the service. Also
  `--on-calendar='*-*-* 18:00'`.

**Remember:** `systemd-run --on-active=SECONDS cmd`.
