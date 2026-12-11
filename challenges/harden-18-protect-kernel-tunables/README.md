# Answer: Make /proc/sys read-only for a service

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   ProtectKernelTunables=yes
systemctl restart app
```

- The service can still read `sysctl` values but can't change them, even as root.
- Its siblings: `ProtectKernelModules=`, `ProtectKernelLogs=`,
  `ProtectControlGroups=`, `ProtectClock=`, `ProtectHostname=`.

**Remember:** `ProtectKernelTunables=yes`.
