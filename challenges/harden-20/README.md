# Answer: Hide the kernel log from a service

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   ProtectKernelLogs=yes
systemctl restart app
```

- Drops `CAP_SYSLOG` and hides `/dev/kmsg` and `/proc/kmsg`, so `dmesg` fails in
  the service.

**Remember:** `ProtectKernelLogs=yes`.
