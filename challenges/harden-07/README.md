# Answer: Give a service empty home folders

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   ProtectHome=tmpfs
systemctl restart app
```

- Unlike `yes`, the folders exist and are writable, but only in the service's
  namespace. Combined with `BindPaths=` or `BindReadOnlyPaths=`, it shows the
  service one file or folder of a home and nothing else.

**Remember:** `ProtectHome=tmpfs`.
