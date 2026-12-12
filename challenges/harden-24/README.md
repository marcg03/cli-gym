# Answer: Forbid a service to make namespaces

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   RestrictNamespaces=yes
systemctl restart app
```

- A seccomp filter on `clone`, `unshare` and `setns`. A list allows some:
  `RestrictNamespaces=net mnt`, or `~user` forbids only user namespaces.

**Remember:** `RestrictNamespaces=yes`.
