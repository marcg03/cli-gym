# Answer: Remove an account by hand

```sh
ls -lt --time-style=+%T /etc | head      # what useradd just wrote
grep -r carol /etc/passwd /etc/shadow /etc/group /etc/subuid /etc/subgid
sed -i '/^carol:/d' /etc/passwd /etc/shadow /etc/subuid /etc/subgid
rm -rf /home/carol /var/spool/mail/carol /var/mail/carol
```

- `useradd` is plain userspace file editing: a line in `/etc/passwd` and
  `/etc/shadow` (locked, `!`), a range in `/etc/subuid` and `/etc/subgid` if
  those files exist, and with `-m` a home copied from `/etc/skel` and
  chowned. The kernel takes no part.
- A group of her own (`/etc/group`, `/etc/gshadow`) only if `USERGROUPS_ENAB
  yes` is in `/etc/login.defs`, as on Debian, Fedora and Arch. NixOS leaves it
  unset, so she joins `users` (GROUP=100 in `/etc/default/useradd`) and no
  group line is written.
- Then: `userdel -r carol` does all this, and `vipw`/`vigr` edit safely.

**Remember:** an account = passwd + shadow (+ group, subuid/subgid, home).
