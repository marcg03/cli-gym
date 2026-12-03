# Linux capabilities

## what
What are Linux capabilities?
---
Root's powers split into about 40 separate privileges (`CAP_*`), so a process
can get one, such as binding low ports, without being root. Linux only.

## sets (medium)
What are a process's capability sets?
---
- **Permitted**: what it may use.
- **Effective**: what it uses now.
- **Inheritable**: what may pass through exec.
- **Bounding**: the most it can ever gain.
- **Ambient**: what non-root programs keep across exec.

`grep Cap /proc/PID/status` shows them.

## net-bind-service
What does `CAP_NET_BIND_SERVICE` allow?
---
Binding to ports below 1024 (80, 443, 22...) without being root.

## net-admin
What does `CAP_NET_ADMIN` allow?
---
Network configuration: interfaces, addresses, routes, firewall rules (nftables),
promiscuous mode. What `ip` and `nft` need to change things.

## net-raw
What does `CAP_NET_RAW` allow?
---
Raw and packet sockets: crafting packets yourself. `ping` (on older setups) and
`tcpdump` need it.

## sys-admin (medium)
What does `CAP_SYS_ADMIN` allow?
---
A catch-all: mount, namespaces, swapon, sethostname, many device ioctls and
dozens more. Called "the new root": giving it is close to giving root.

## sys-ptrace
What does `CAP_SYS_PTRACE` allow?
---
Tracing and inspecting any process (`ptrace`, `strace -p`, `gdb -p`, reading
another user's `/proc/PID/mem`).

## dac-override
What does `CAP_DAC_OVERRIDE` allow?
---
Ignoring file read, write and execute permissions. (Executing still needs at
least one x bit set.)

## dac-read-search
What does `CAP_DAC_READ_SEARCH` allow?
---
Ignoring read permissions on files and search permissions on folders: reading
anything, but not writing. Backup tools use it.

## chown
What does `CAP_CHOWN` allow?
---
Changing the owner and group of any file.

## fowner
What does `CAP_FOWNER` allow?
---
Acting as the owner of any file: `chmod`, setting times, ACLs and the
like on files you don't own.

## setuid-setgid
What do `CAP_SETUID` and `CAP_SETGID` allow?
---
Switching to any user or group ID (`setuid`, `setgid`, `setgroups`). `su`,
`sudo` and login programs need them. Having `CAP_SETUID` is as good as root.

## kill
What does `CAP_KILL` allow?
---
Sending signals to processes of other users.

## sys-time
What does `CAP_SYS_TIME` allow?
---
Setting the system clock (`date -s`, NTP daemons) and the hardware clock.

## sys-module
What does `CAP_SYS_MODULE` allow?
---
Loading and unloading kernel modules (`modprobe`, `rmmod`). Equivalent to full
control of the kernel.

## sys-resource
What does `CAP_SYS_RESOURCE` allow?
---
Going over resource limits: raising hard `ulimit`s, using reserved disk space,
bigger pipe buffers and message queues.

## sys-nice
What does `CAP_SYS_NICE` allow?
---
Raising priority (negative nice), real-time scheduling (`chrt`), and setting the
CPU affinity and priority of other users' processes.

## ipc-lock
What does `CAP_IPC_LOCK` allow?
---
Locking memory so it is never swapped (`mlock`, `mlockall`) beyond the
`RLIMIT_MEMLOCK` limit. Used by databases and for secrets.

## audit-write
What does `CAP_AUDIT_WRITE` allow?
---
Writing records to the kernel audit log. Login programs and `sshd` need it.

## bpf (medium)
What does `CAP_BPF` allow?
---
Loading BPF programs and creating maps (since Linux 5.8). Tracing ones also need
`CAP_PERFMON`; networking ones also `CAP_NET_ADMIN`.

## perfmon (medium)
What does `CAP_PERFMON` allow?
---
Performance monitoring: `perf` on the whole system and kernel, beyond what
`perf_event_paranoid` allows (since Linux 5.8).

## sys-chroot
What does `CAP_SYS_CHROOT` allow?
---
Calling `chroot`: changing a process's root folder.

## mknod
What does `CAP_MKNOD` allow?
---
Creating device files with `mknod` (block and character devices).

## linux-immutable
What does `CAP_LINUX_IMMUTABLE` allow?
---
Setting and clearing the immutable and append-only file attributes
(`chattr +i`, `chattr +a`).

## file-caps (medium)
How does a program get capabilities without being root?
---
- **File capabilities**: `setcap cap_net_bind_service=+ep prog`, given at exec.
- **Ambient capabilities** from the parent, as with systemd's
  `AmbientCapabilities=`.

## no-new-privs (medium)
What does `no_new_privs` do?
---
A process flag, inherited and never cleared: exec can no longer grant
privileges, so setuid bits and file capabilities are ignored. Linux only.
systemd's `NoNewPrivileges=` sets it.
