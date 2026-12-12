# Answer: Read a user's entry

```sh
getent passwd alice > out.txt
```

- Each line of `/etc/passwd` is `name:x:uid:gid:comment:home:shell`, separated by
  colons. The `x` means the password hash is in `/etc/shadow`.
- `getent passwd` also finds users from other sources, like LDAP, and
  `getent group` reads groups.

**Remember:** `getent passwd user`: home is field 6, shell field 7.
