# Answer: Show a service one file of /root

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   ProtectHome=tmpfs
#   BindReadOnlyPaths=/root/app.conf
systemctl restart app
```

- With `ProtectHome=yes` the folders are inaccessible, so nothing can be bound
  inside them. `tmpfs` makes them empty but usable, and the bind puts the one
  file back, read-only.

**Remember:** `ProtectHome=tmpfs` + `BindReadOnlyPaths=`: an allow list in home.
