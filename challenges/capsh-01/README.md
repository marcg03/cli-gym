# Answer: Drop one capability with capsh

```sh
capsh --drop=cap_chown -- -c 'exec "$@"' box "$@"
```

- `capsh` changes capabilities, then runs a shell with the arguments after
  `--` (here `-c SCRIPT NAME ARGS`). `--drop=` removes from the bounding set.
- `capsh --print` shows the current sets; `--decode=HEX` reads a mask from
  `/proc/PID/status`; `--user=NAME` switches user.

**Remember:** `capsh --drop=CAP -- -c 'cmd'`.
