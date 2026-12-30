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

## kernel-vs-systemd
In `/sys/fs/cgroup/system.slice/web.service/memory.max`, what is the kernel's and
what is systemd's?
---
Kernel: the tree itself, the files in every folder, and enforcing the limit.
systemd: the folders `system.slice` and `web.service` (it made them with `mkdir`
and chose the names), which processes are in them, and the value it wrote for
`MemoryMax=`. The kernel knows no slices, services or containers.

## inherit
Which cgroup does a new process start in?
---
Its parent's. It stays there whatever happens to the parent, so a service can't
lose track of a child by forking or detaching. Only writing its PID to another
`cgroup.procs`, which takes permission, moves it.

## effective-limit (medium)
A group has `memory.max` 500M, its parent 200M. How much can the group use?
---
200M at most, and less if its siblings use some of it: a limit covers the
whole subtree, and every group on the way up to the root applies.

## weight-vs-max (medium)
`cpu.weight` versus `cpu.max`?
---
`cpu.weight` is a share (1 to 10000, default 100) against the sibling groups,
and only matters when the CPU is contended. `cpu.max` is a hard cap, even on an
idle machine. In systemd: `CPUWeight=` and `CPUQuota=`.

## high-vs-max (medium)
`memory.high` versus `memory.max`?
---
Over `memory.high` the kernel reclaims memory and slows the group down, without
killing. At `memory.max` it reclaims, and if that isn't enough, kills a process
in the group. In systemd: `MemoryHigh=` and `MemoryMax=`.

## single-writer (hard)
Why not make your own groups inside `system.slice`?
---
systemd is the only writer of its part of the tree, and may change or remove
what it finds there. To manage groups yourself on a systemd machine, get a
subtree of your own: a unit with `Delegate=yes`. That is what container
runtimes do.
