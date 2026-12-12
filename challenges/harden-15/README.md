# Answer: Stop a service from gaining privileges

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   NoNewPrivileges=yes
systemctl restart app
```

- Sets the kernel's `no_new_privs` flag, which children inherit and can't clear
  (`NoNewPrivs: 1` in `/proc/PID/status`). `sudo` stops working in the service.
- Many settings turn it on by themselves, such as `SystemCallFilter=` and
  `DynamicUser=` for non-root services.

**Remember:** `NoNewPrivileges=yes`.
