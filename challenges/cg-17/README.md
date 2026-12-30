# Answer: Fix a service that crawls without using CPU

```sh
grep high /sys/fs/cgroup/system.slice/cache.service/memory.events    # grows
systemctl show -p MemoryHigh cache                                   # 33554432
systemctl set-property --runtime cache MemoryHigh=infinity
```

- Kernel: above `memory.high` a group isn't killed: the kernel takes memory back from
  it and puts its processes to sleep each time they ask for more. Above `memory.max`, it
  kills.
- `MemoryHigh=` is the soft limit, `MemoryMax=` the hard one. Seen from outside, the
  first looks like a hang.
- `memory.pressure` shows how much time the group loses waiting for memory.

**Remember:** slow, idle, not killed: look at `memory.high`.
