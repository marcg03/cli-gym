# Answer: Make the whole file system read-only for a service

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   ProtectSystem=strict
systemctl restart app
```

- `ProtectSystem=strict` remounts everything read-only in the service's mount
  namespace; `ReadWritePaths=` and the `StateDirectory=` family open holes.
- `true` covers `/usr` and `/boot`, `full` adds `/etc`.

**Remember:** `ProtectSystem=strict`.
