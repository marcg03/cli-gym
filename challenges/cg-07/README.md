# Answer: Make a cgroup by hand

```sh
mkdir /sys/fs/cgroup/lab
ls /sys/fs/cgroup/lab
```

- Kernel: `/sys/fs/cgroup` is not a disk folder but a view of the kernel's
  cgroups. `mkdir` there makes a cgroup, and its files (`cgroup.procs`,
  `memory.max`...) appear by themselves.
- systemd makes its groups the same way: `system.slice/worker.service` is a
  folder it created. Nothing is registered with systemd here, and it doesn't
  know `lab`.
- It takes write permission on the parent folder: root, or a user who was given a
  subtree.

**Remember:** `mkdir` in `/sys/fs/cgroup` makes a cgroup.
