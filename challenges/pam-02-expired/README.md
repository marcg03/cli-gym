# Answer: Fix a user who can't log in

```sh
su alice                  # Your account has expired; please contact your system administrator
chage -l alice            # Account expires: Jan 01, 1970
chage -E -1 alice         # never expires
```

- Root skips the `auth` step (`pam_rootok`), but `account` still runs: expired
  accounts, locked passwords (`passwd -S`: L), `pam_nologin` (`/etc/nologin`),
  `pam_access`, `pam_time` all refuse there.
- The message, or `journalctl` (PAM logs each refusal), tells which step said no.

**Remember:** a user can't log in, root included: `chage -l`, `passwd -S`,
`/etc/nologin`.
