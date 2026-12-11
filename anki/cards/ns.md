# Namespaces

## uts
What does a UTS namespace isolate?
---
Two names: the hostname and the NIS domain name (`sethostname`,
`setdomainname`, as `uname -n` shows). A process in a new UTS namespace can
rename its host without touching the real one.

## uts-name (medium)
Why is it called UTS?
---
From `struct utsname`, the result of `uname(2)`: UTS is "UNIX Time-sharing
System". The struct holds the system name, node name (hostname), release,
version and machine; only the node name and domain name are per namespace.

## what
What is a Linux namespace?
---
A kernel feature that gives a group of processes their own copy of one global
resource (mounts, PIDs, network, hostname...), so changes inside don't affect
the rest. Containers are namespaces plus cgroups plus a root filesystem.

## kinds
Which namespace kinds does Linux have?
---
Eight: mount (`mnt`), PID, network (`net`), IPC, UTS, user, cgroup and time.
`lsns` lists the ones in use; `/proc/PID/ns/` shows a process's.

## mnt
What does a mount namespace isolate?
---
The list of mounts: mounting or unmounting inside doesn't change what other
namespaces see (subject to propagation). The first namespace ever added (2002),
hence its flag name `CLONE_NEWNS`.

## pid
What does a PID namespace isolate?
---
Process IDs: the first process is PID 1 there and sees only its descendants.
The parent namespace still sees them under other PIDs (`NSpid` in
`/proc/PID/status`).

## net
What does a network namespace isolate?
---
Network devices, addresses, routes, firewall rules, sockets and ports. A new
one has only a `lo` device, down; a veth pair links it to another.

## ipc
What does an IPC namespace isolate?
---
System V IPC objects (shared memory, semaphores, message queues) and POSIX
message queues.

## user (medium)
What does a user namespace isolate?
---
User and group IDs and capabilities: a process can be uid 0 with every
capability inside, while being an ordinary user outside. Its capabilities only
count over objects owned by that namespace.

## cgroup (medium)
What does a cgroup namespace isolate?
---
The view of the cgroup tree: the process's own cgroup appears as `/` in
`/proc/self/cgroup` and in a newly mounted cgroupfs.

## time (hard)
What does a time namespace isolate?
---
The offsets of `CLOCK_MONOTONIC` and `CLOCK_BOOTTIME`, so a restored or
migrated container sees a continuous uptime (`unshare -T --boottime N`). The
wall clock is not namespaced.

## ns-files (medium)
What are the files in `/proc/PID/ns/`?
---
One handle per namespace kind (`net -> net:[4026531840]`). Two processes share
a namespace when the numbers match; opening one and calling `setns()` joins it
(`nsenter`).

## lifetime (medium)
When does a namespace disappear?
---
When nothing references it anymore: no process inside, no open
`/proc/PID/ns/` file descriptor and no bind mount of that file (`ip netns add`
and `unshare --net=FILE` keep one that way).

## syscalls (medium)
`clone()`, `unshare()` and `setns()` with namespaces?
---
`clone(CLONE_NEW*)` starts a child in new namespaces; `unshare(CLONE_NEW*)`
moves the caller into new ones (PID: only its future children); `setns(fd)`
joins an existing one.

## pid1 (medium)
What duties does PID 1 of a PID namespace have?
---
It adopts and must reap orphaned processes, it ignores signals it has no
handler for (even SIGTERM from inside), and when it exits every other process
in the namespace is killed.

## fork-enomem (medium, react)
After `unshare -p bash`, the second command fails with `fork: Cannot allocate
memory`. Why?
---
Without `--fork`, bash stays in the old PID namespace; its first child becomes
PID 1 of the new one and exits, which closes the namespace to new processes.
`unshare -pf` makes the forked child PID 1 instead.
