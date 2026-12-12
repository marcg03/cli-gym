# Answer: Read a service's exposure score

```sh
systemd-analyze security app    # each setting, then the overall level
```

- Scores run from 0 (locked down) to 10 (fully exposed): each missing sandbox
  setting adds its weight. It measures settings, not the program's real risk.
- Without a unit, it lists every loaded service with its score.

**Remember:** `systemd-analyze security unit`.
