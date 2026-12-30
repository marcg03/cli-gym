# Answer: Kill every process of a cgroup

```sh
echo 1 > /sys/fs/cgroup/lab/cgroup.kill
```

- Kernel: every process of the subtree gets `SIGKILL`, including any that is
  being forked meanwhile, which a loop over PIDs can miss.
- systemd's way of ending a service is gentler: `systemctl stop` sends `SIGTERM` to the
  whole group, then `SIGKILL` to what is left after `TimeoutStopSec=`.

**Remember:** `echo 1 > cgroup.kill`.
