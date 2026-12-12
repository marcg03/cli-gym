# Answer: Run a service in its own user namespace

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   PrivateUsers=yes
systemctl restart app
```

- Inside, every other uid shows as `nobody` (65534), and capabilities count
  only in that namespace: root in it can't touch the machine's kernel.
- `cat /proc/PID/uid_map` shows the mapping.

**Remember:** `PrivateUsers=yes`.
