# Answer: Run a script on every su

```sh
sed -i '$a session optional pam_exec.so type=open_session /usr/local/bin/su-log' /etc/pam.d/su
```

- `pam_exec` runs a program with the PAM items in its environment: `PAM_USER`,
  `PAM_RUSER`, `PAM_RHOST`, `PAM_TTY`, `PAM_SERVICE`, `PAM_TYPE` (the step).
- In `session` it runs twice, at open and at close: `type=open_session` keeps
  the first only (or test `$PAM_TYPE` in the script).
- `optional`: a failing script doesn't block su. `required` would, and a broken
  script would lock everyone out. `quiet`, `log=FILE`, `expose_authtok` (the
  password on stdin, in `auth`) are other options.
- `>>` on `/etc/pam.d/su` fails on NixOS: it writes through the link into the
  read-only store. `sed -i` replaces the link with a file.

**Remember:** `session optional pam_exec.so type=open_session /path/script`.
