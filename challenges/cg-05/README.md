# Answer: Run a command with a memory limit

```sh
systemd-run --unit batch -p MemoryMax=50M sleep 1000
systemctl status batch
systemd-run --scope -p MemoryMax=50M make   # in the foreground, in your terminal
```

- `systemd-run` turns any command into a unit with its own cgroup, logs and limits,
  without writing a unit file. `--user` for your own session.

**Remember:** `systemd-run -p Property=value command`.
