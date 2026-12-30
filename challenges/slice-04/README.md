# Answer: Put a service in a slice

```sh
systemctl edit report
systemctl restart report
```

with this in the editor:

```ini
[Service]
Slice=batch.slice
```

- systemd: `Slice=` is read when the service starts. A running service keeps its
  cgroup until it's restarted.
- `systemctl set-property` can't change it: that is for limits only.

**Remember:** `Slice=` in `[Service]`, then restart.
