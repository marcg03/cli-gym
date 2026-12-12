# Answer: Read a cgroup limit

```sh
cat /sys/fs/cgroup/system.slice/worker.service/memory.max > out.txt     # 100663296
cat /sys/fs/cgroup/system.slice/worker.service/memory.current # in use now
```

- Each cgroup folder has the controllers' files: `memory.max`, `memory.high`,
  `memory.current`, `memory.events` (oom kills), `cpu.max`, `cpu.stat`, `pids.max`,
  `io.max`. `max` means no limit.
- systemd writes them from `MemoryMax=`, `CPUQuota=`... Change them through
  systemd, which would undo direct writes.

**Remember:** `/sys/fs/cgroup/<slice>/<unit>/memory.max`.
