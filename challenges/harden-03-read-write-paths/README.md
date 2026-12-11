# Answer: Let a read-only service write one folder

```sh
journalctl -u app       # /srv/data/out.log: Read-only file system
systemctl edit app       # in the editor, add:
#   [Service]
#   ReadWritePaths=/srv/data
systemctl restart app
```

- Under `ProtectSystem=strict`, `ReadWritePaths=` lists the paths the service
  may still write. The path must exist, or the service fails to start (prefix
  it with `-` to skip a missing one).
- For the service's own data, `StateDirectory=` is cleaner: systemd creates it.

**Remember:** `ReadWritePaths=` opens a path under `ProtectSystem=strict`.
