# Answer: See a service's processes

```sh
cat /sys/fs/cgroup/system.slice/worker.service/cgroup.procs > out.txt
```

- Kernel: a cgroup groups processes, to count and limit them together. Children start
  in their parent's group and stay in it, even one that was detached and now has PID 1 as
  its parent. `/sys/fs/cgroup` shows the groups as folders.
- systemd: it makes one group per service, and names the folders: `worker.service`,
  inside `system.slice`, the group of all system services.
- `systemctl status worker` and `systemd-cgls -u worker.service` show the same
  processes, with their commands.

**Remember:** `/sys/fs/cgroup/system.slice/NAME.service/cgroup.procs`.
