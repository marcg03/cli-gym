# Answer: Switch user with a clean environment

```sh
setpriv --reuid=nobody --regid=nogroup --clear-groups --reset-env "$@"
```

- `--reset-env` clears the environment except `TERM`, then sets `HOME`,
  `SHELL`, `USER`, `LOGNAME` from `/etc/passwd` and a default `PATH`
  (`/usr/local/bin:/bin:/usr/bin`, which finds nothing on NixOS: use full paths).

**Remember:** `--reset-env`.
