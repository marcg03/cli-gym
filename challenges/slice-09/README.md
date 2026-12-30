# Answer: List every process under a slice

```sh
find /sys/fs/cgroup/batch.slice -name cgroup.procs -exec cat {} + > out.txt
```

- Kernel: `cgroup.procs` lists the group's own members, not those of the groups below. But
  the counters and limits (`memory.current`, `pids.current`) do cover everything
  below.
- systemd puts processes only in services and scopes, so a slice's `cgroup.procs` is
  always empty.
- `systemd-cgls -u batch.slice` shows the same, for reading.

**Remember:** a slice holds no processes itself; its services do.
