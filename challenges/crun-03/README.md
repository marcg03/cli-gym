# Answer: Run an OCI container without a terminal

```sh
jq '.process.terminal = false' config.json > c && mv c config.json
crun run -d demo
```

- `"terminal": true` (the default of `crun spec`) asks the runtime for a pty
  on the caller's terminal or a `--console-socket`; detached or scripted
  containers set it to false.

**Remember:** `process.terminal: false` for detached runs.
