# Answer: Look up a user through NSS

```sh
getent passwd alice       # alice:x:1000:100::/srv/alice:/run/current-system/sw/bin/bash
getent group wheel
getent hosts localhost
```

- `getent` asks through NSS, like every program does, so it also sees users from
  LDAP, SSSD or systemd-homed, and hosts from DNS. `/etc/passwd` alone may not
  hold them.
- `/etc/nsswitch.conf` lists where each database is looked up, in order.

**Remember:** `getent database key`.
