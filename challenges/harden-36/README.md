# Answer: Find the best sandboxed service

```sh
systemd-analyze security                # every service, with its score
systemd-analyze security | sort -k2 -n | head -2
```

- Without a unit name it scores every loaded service: a quick map of what runs
  with the most freedom.

**Remember:** `systemd-analyze security` with no unit lists them all.
