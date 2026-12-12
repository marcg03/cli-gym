# Answer: Show a file to a service at another path

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   BindReadOnlyPaths=/srv/conf/app.conf:/etc/app.conf
systemctl restart app
```

- `BindPaths=` and `BindReadOnlyPaths=` take `source:destination`, or just one
  path for the same place. systemd creates a missing destination.
- Bound only in the service's mount namespace: the machine's `/etc` is unchanged.

**Remember:** `BindReadOnlyPaths=src:dest`.
