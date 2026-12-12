# Answer: Run a command inside a running firejail

```sh
firejail --list                       # PID:user:name:command of each sandbox
firejail --join=web hostname > out.txt
```

- `--join=NAME|PID` enters a running sandbox's namespaces (and filters) to run
  a command there, like `nsenter` for firejail. `--name=` names a sandbox at
  start; `--shutdown=NAME` stops it.

**Remember:** `firejail --list`, `firejail --join=NAME cmd`.
