# Answer: Mount an empty folder over a path for a service

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   TemporaryFileSystem=/srv:ro
systemctl restart app
```

- `TemporaryFileSystem=path[:options]` mounts a fresh tmpfs there. With `ro`
  and a few `BindReadOnlyPaths=` on top, the service sees an allow-list.

**Remember:** `TemporaryFileSystem=path:ro`.
