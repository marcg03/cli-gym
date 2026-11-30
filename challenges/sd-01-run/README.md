# Answer: Run a command as a temporary service

```sh
systemd-run --unit=nap sleep 300
```

- `systemd-run` starts a command as a transient unit: logged to the journal,
  managed by systemctl, gone when it ends.
- `--on-active=30` runs it in 30 seconds instead, `-p` sets unit properties.

**Remember:** `systemd-run --unit=name cmd`.
