# Answer: Fix sudo inside a service

```sh
journalctl -u deploy        # sudo: effective uid is not 0, is ... nosuid ...?
systemctl show -p NoNewPrivileges deploy
systemctl edit --runtime deploy     # [Service] NoNewPrivileges=no
systemctl start deploy
```

- Kernel: the only way up from a normal uid is `execve` of a setuid file: the
  kernel sets the effective uid to the file's owner. With `no_new_privs` set
  on the process (here `NoNewPrivileges=yes`), or on a `nosuid` mount, it
  ignores the setuid bit and file capabilities.
- Userspace: `sudo` then starts with effective uid alice, not 0, notices, and
  prints the "nosuid" message. No sudo rule can fix that.
- Many systemd sandbox options turn `NoNewPrivileges` on by themselves
  (`SystemCallFilter=`, `RestrictNamespaces=`...): `systemctl show` tells.

**Remember:** sudo "effective uid is not 0" = no_new_privs or nosuid.
