# Answer: Score a unit file before installing it

```sh
systemd-analyze security --offline=yes /root/web.service
```

- `--offline=yes` reads the unit file itself instead of asking the running
  systemd, so it works on files in a repository or in CI.

**Remember:** `systemd-analyze security --offline=yes FILE`.
