# Answer: Let a dynamic user keep its data

```sh
journalctl -u app       # /var/lib/app/count: No such file or directory
systemctl edit app       # in the editor, add:
#   [Service]
#   StateDirectory=app
systemctl restart app
```

- A dynamic user can't write anywhere on disk: `DynamicUser=` implies
  `ProtectSystem=strict`. `StateDirectory=app` gives it `/var/lib/app` (really
  `/var/lib/private/app`, chowned to whatever uid it gets each start).

**Remember:** `DynamicUser=` writes only to `StateDirectory=` and friends.
