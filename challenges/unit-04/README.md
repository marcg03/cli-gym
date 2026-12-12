# Answer: Load a service's variables from a file

```ini
[Service]
EnvironmentFile=/root/report.env
```

- `EnvironmentFile=` reads `NAME=value` lines; `Environment=NAME=value` sets one
  in the unit. Services don't see your shell's variables.

**Remember:** `EnvironmentFile=/path`.
