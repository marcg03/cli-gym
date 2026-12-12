# Answer: Write a systemd time span

```sh
echo 'TimeoutStartSec=1min 30s' > timeout.conf
```

- systemd spans: `us ms s min h d w M y`, combined freely: `1min 30s`, `1m30s`,
  `90s`, `1.5min`. `m` is minutes; `M` is a month.
- `sleep` and `timeout` use single-letter suffixes instead, `s m h d`, and no
  spaces: `sleep 1.5m`, `timeout 90s cmd`. `nix-collect-garbage
  --delete-older-than` takes only days: `30d`.

**Remember:** systemd spans: `1min 30s`; `m` = minute, `M` = month; check with `systemd-analyze timespan`.
