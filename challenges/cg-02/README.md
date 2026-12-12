# Answer: Find a process's cgroup

```sh
cat /proc/$(systemctl show -p MainPID --value worker)/cgroup > out.txt
cat /proc/$(pidof sleep)/cgroup     # 0::/system.slice/worker.service
systemd-cgls                        # the whole tree
systemctl status worker             # CGroup: line
```

- cgroups v2 is one tree under `/sys/fs/cgroup/`. systemd puts each service in
  its own cgroup, under a slice: `system.slice`, `user.slice`, `machine.slice`.
- `0::` means the unified (v2) hierarchy. Lines like `4:memory:/...` mean the old v1.

**Remember:** `/proc/PID/cgroup`, `systemd-cgls`.
