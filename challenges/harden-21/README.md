# Answer: Make the cgroup tree read-only for a service

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   ProtectControlGroups=yes
systemctl restart app
```

- The service can't move processes or change limits through cgroupfs. Only
  container managers need it writable (`Delegate=yes` hands over a subtree).

**Remember:** `ProtectControlGroups=yes`.
