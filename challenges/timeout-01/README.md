# Answer: Stop a command that hangs

```sh
timeout 2 ./fetch.sh; echo $? > out.txt       # 124 when it timed out
```

- `timeout DURATION cmd` sends TERM after the duration (`2`, `30s`, `5m`).
  Status 124 means "timed out"; otherwise it is the command's own status.

**Remember:** `timeout 2s cmd`; 124 = timed out.
