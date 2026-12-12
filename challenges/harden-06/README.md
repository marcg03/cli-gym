# Answer: Hide the home folders from a service

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   ProtectHome=yes
systemctl restart app
```

- `yes`: the three folders look empty and unreadable. `read-only`: visible but
  not writable. `tmpfs`: empty writable tmpfs, so a path can be bound back in.

**Remember:** `ProtectHome=yes`.
