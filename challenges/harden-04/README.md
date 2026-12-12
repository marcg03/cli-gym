# Answer: Let systemd create a service's state folder

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   StateDirectory=app
systemctl restart app
```

- systemd creates `/var/lib/app`, gives it to the service's user, makes it
  writable even under `ProtectSystem=strict`, and sets `$STATE_DIRECTORY`.
- The family: `StateDirectory=` `/var/lib`, `CacheDirectory=` `/var/cache`,
  `LogsDirectory=` `/var/log`, `RuntimeDirectory=` `/run` (removed at stop),
  `ConfigurationDirectory=` `/etc` (read-only).

**Remember:** `StateDirectory=name` makes `/var/lib/name`.
