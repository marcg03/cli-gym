# Answer: Allow a service only usual system calls

```sh
systemd-analyze syscall-filter @system-service   # what the group holds
systemctl edit app       # in the editor, add:
#   [Service]
#   SystemCallFilter=@system-service
systemctl restart app
```

- An allow list: any other call kills the service with `SIGSYS`. With `~` first
  it's a deny list: `SystemCallFilter=~@privileged @resources`.
- It also sets `NoNewPrivileges=yes` for non-root services.

**Remember:** `SystemCallFilter=@system-service`.
