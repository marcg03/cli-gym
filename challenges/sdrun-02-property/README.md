# Answer: Sandbox a one-off command with systemd

```sh
systemd-run -P -q -E PATH -p ProtectSystem=strict "$@"
```

- `-p NAME=VALUE` sets any unit setting on the transient service, so every
  sandbox option of unit files works for a one-off command.

**Remember:** `systemd-run -p Setting=value`.
