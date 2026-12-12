# Answer: Read a polkit action

```sh
pkaction --verbose --action-id org.freedesktop.systemd1.manage-units | awk -F': *' '/implicit active/ { print $2 }' > out.txt
pkaction | grep systemd1
pkaction --verbose --action-id org.freedesktop.systemd1.manage-units
#   implicit any:      auth_admin
#   implicit inactive: auth_admin
#   implicit active:   auth_admin_keep
```

- polkit decides whether an unprivileged program may ask a privileged service
  for something (start a unit, mount a disk, reboot). That's the password dialog
  of a desktop.
- `yes`, `no`, `auth_self` (your password), `auth_admin` (an admin's), `_keep`
  remembers it a few minutes. Active means the local seat's current session.

**Remember:** `pkaction --verbose --action-id id`.
