# cgroups v2

## what
What is a cgroup?
---
A group of processes the kernel accounts and limits together (memory, CPU, I/O,
number of processes), arranged in one tree mounted at `/sys/fs/cgroup`.

## proc-cgroup
Which cgroup is a process in?
---
`cat /proc/PID/cgroup` (`0::/system.slice/nginx.service` on v2);
`systemd-cgls` shows the tree, `systemctl status` a unit's part.

## controllers (medium)
What are cgroup controllers?
---
The resources a cgroup can limit: `memory`, `cpu`, `io`, `pids`, `cpuset`,
`hugetlb`... listed in `cgroup.controllers`; a parent enables them for its
children in `cgroup.subtree_control`.

## no-internal (hard)
What is the "no internal processes" rule?
---
A cgroup (other than the root) that hands controllers to children can't hold
processes itself: processes live in leaves.

## delegation (hard)
What is cgroup delegation?
---
Giving a subtree to an unprivileged manager (a user's systemd, a container
runtime): its files are chowned to them. systemd units do it with
`Delegate=yes`.

## files (medium)
What do `memory.max`, `cpu.max` and `pids.max` hold?
---
The hard memory limit in bytes, the CPU quota and period (`50000 100000` is
half a CPU), and the most processes. `max` means no limit.
