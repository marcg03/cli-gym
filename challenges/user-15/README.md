# Answer: Give an account its missing home

```sh
getent passwd carol                       # home: /home/carol, only a string
mkdir /home/carol
cp -rT /etc/skel /home/carol
chown -R carol:users /home/carol
chmod 700 /home/carol
```

- Without `-m`, `useradd` only writes the path into `/etc/passwd`; nothing
  creates the folder. `-m` copies `/etc/skel` (SKEL in
  `/etc/default/useradd`), chowns it to the user and sets the mode from
  `HOME_MODE`, or 0777 minus `UMASK` in `/etc/login.defs` (077 on NixOS: 700).
- Userspace only: login (`pam_unix`/`login`) does the `cd`, and with no folder
  falls back to `/` with a warning. `pam_mkhomedir` can create it on first
  login.

**Remember:** passwd's home is just a string: `-m` (skel + chown) makes it.
