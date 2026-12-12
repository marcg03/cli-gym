# Answer: Write a service unit

```ini
[Unit]
Description=hello

[Service]
ExecStart=/run/current-system/sw/bin/bash /root/hello.sh
```

- `[Unit]` describes it, `[Service]` says what to run. ExecStart needs an
  absolute path.
- After adding or changing a file: `systemctl daemon-reload`.

**Remember:** `[Unit]`, `[Service] ExecStart=`, `[Install]`.
