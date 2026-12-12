# Answer: Stop a service from renaming the machine

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   ProtectHostname=yes
systemctl restart app
```

- Runs the service in its own UTS namespace (and blocks `sethostname`), so a
  change would stay inside it.

**Remember:** `ProtectHostname=yes`.
