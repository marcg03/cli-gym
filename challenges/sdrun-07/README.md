# Answer: Fix a systemd-run that refuses a property

```sh
systemd-run -P -q -E PATH -p PrivateNetwork=yes "$@"
```

- `--scope` runs the command directly as a child of `systemd-run`, only moved
  into a new cgroup: scopes take resource settings (`MemoryMax=`,
  `CPUQuota=`) but no sandboxing, which happens when systemd forks a service.

**Remember:** Scopes take only resource settings; sandboxing needs a service.
