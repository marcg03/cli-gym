# Answer: Give a service a folder in /run

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   RuntimeDirectory=app
systemctl restart app
```

- `RuntimeDirectory=` lives in `/run` (a tmpfs) and goes away at stop, unless
  `RuntimeDirectoryPreserve=yes`. `$RUNTIME_DIRECTORY` holds its path.
- `RuntimeDirectoryMode=` sets its permissions (0755 by default).

**Remember:** `RuntimeDirectory=name`: `/run/name` for the service's life.
