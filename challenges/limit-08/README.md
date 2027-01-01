# Answer: Fix a limited command that lost your shell's settings

```sh
systemd-run --scope -p MemoryMax=200M ./build.sh
```

- Without `--scope` systemd starts the command, as a service: in `/`, with systemd's own
  variables, not your shell's.
- With `--scope` your shell starts it, and systemd only makes the group around it. So
  it inherits all that a normal command does.

**Remember:** your normal command plus a limit: `--scope`.
