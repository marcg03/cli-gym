# Answer: Find a failed su in the journal

```sh
journalctl -t su | grep 'authentication failure'
# su[412]: pam_unix(su:auth): authentication failure; logname= uid=1001 euid=0 tty=/dev/pts/0 ruser=bob rhost=  user=root
# su[412]: FAILED SU (to root) bob on pts/0
```

- PAM modules log through syslog under the program's name, prefixed with
  `module(service:step)`: here `pam_unix` in su's `auth` step.
- `ruser` is who asked (the requesting user), `user` the account they wanted.
  `logname` comes from the login uid, empty outside a login session.
- The same failures for sudo, login or sshd: `journalctl -t sudo`,
  `journalctl _COMM=sshd`, or `journalctl | grep 'authentication failure'`.

**Remember:** `journalctl -t su`: `pam_unix(su:auth): authentication failure ... ruser=WHO user=TARGET`.
