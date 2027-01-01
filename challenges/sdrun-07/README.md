# Answer: Fix a systemd-run that refuses a property

```sh
systemd-run -P -q -E PATH -p PrivateNetwork=yes "$@"
```

- With `--scope` systemd doesn't start the command: `systemd-run` moves into a
  new cgroup and turns into it. So scopes take resource settings (`MemoryMax=`,
  `CPUQuota=`) but no sandboxing, which happens when systemd forks a service.

**Remember:** Scopes take only resource settings; sandboxing needs a service.
