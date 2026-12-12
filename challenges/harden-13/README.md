# Answer: Run a service as a user made on the fly

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   DynamicUser=yes
systemctl restart app
```

- The uid comes from 61184 to 65519, named after the unit (or `User=`). It
  implies `ProtectSystem=strict`, `ProtectHome=read-only`, `PrivateTmp=yes`,
  `NoNewPrivileges=yes` and `RemoveIPC=yes`.
- The user can only write `StateDirectory=` and friends (kept in
  `/var/lib/private/`).

**Remember:** `DynamicUser=yes`.
