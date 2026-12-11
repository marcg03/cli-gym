# Answer: Make login honor /etc/nologin

```sh
sed -i '/^account .*pam_unix.so/i account required pam_nologin.so' /etc/pam.d/login
```

- `/etc/nologin` means nothing by itself: `pam_nologin` reads it, refuses every
  user but root and shows them its text. Most distributions put it in
  `login` and `sshd`; NixOS's stacks don't have it.
- In `auth` it must come before the `sufficient` `pam_unix` line, or a right
  password skips it. In `account` it also catches sshd key logins.
- systemd creates `/run/nologin` during shutdown, which `pam_nologin` reads too.

**Remember:** `/etc/nologin` works only through `account required pam_nologin.so`.
