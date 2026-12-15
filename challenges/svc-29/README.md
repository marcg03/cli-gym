# Answer: Limit a service's memory until the next boot

```sh
systemctl set-property --runtime worker MemoryMax=200M
```

- It applies to the running unit's cgroup at once (the kernel enforces
  it) and writes a drop-in under `/run/systemd/system.control/`; without
  `--runtime` it goes to `/etc/systemd/system.control/` and persists.
- Works for resource-control settings: MemoryMax, CPUQuota, TasksMax,
  IOWeight, CPUWeight...

**Remember:** `systemctl set-property --runtime UNIT KEY=VALUE` changes a resource setting live, until reboot.
