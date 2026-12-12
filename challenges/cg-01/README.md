# Answer: See a service's processes

```sh
cat /sys/fs/cgroup/system.slice/worker.service/cgroup.procs > out.txt
systemd-cgls                   # every slice and service with its processes
systemd-cgls -u worker.service
systemctl status worker        # the CGroup: part
```

- A cgroup groups processes so the kernel can count and limit them together.
  systemd gives each service its own, so even forked children stay with it.
- `systemd-cgtop` shows the CPU and memory each one uses, live.

**Remember:** `systemd-cgls`, `systemd-cgtop`.
