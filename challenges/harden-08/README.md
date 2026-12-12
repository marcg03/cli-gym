# Answer: Hide one file from a service

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   InaccessiblePaths=/srv/secret
systemctl restart app
```

- The path gets an empty, mode 000 node bound over it. `ReadOnlyPaths=` makes a
  path read-only instead; `NoExecPaths=` forbids running programs from it.
- A leading `-` ignores a missing path, as in all the path lists.

**Remember:** `InaccessiblePaths=path`.
