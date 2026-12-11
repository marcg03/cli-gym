# systemd service sandboxing

## how
How does systemd sandbox a service?
---
At each start, before running `ExecStart=`, it sets the process up with kernel
features: mount namespaces (read-only or hidden paths), other namespaces
(network, users, UTS, IPC), seccomp filters (system calls), capabilities and
cgroups (resources, IP filters). The program itself needs no changes.

## when-applies (react)
You add a sandbox setting to a running service. When does it take effect?
---
At the next start. `systemctl daemon-reload` reads the new setting (`systemctl
edit` does it for you), then `systemctl restart` applies it.

## exposure (medium)
What does the exposure score of `systemd-analyze security` measure?
---
How many sandbox settings a unit lacks, each weighted, from 0.0 (locked down)
to 10.0 (none). It reads the unit's settings only: it says nothing about bugs
in the program. Below about 5 counts as OK, 9 and up as UNSAFE.

## nixos-settings (medium)
How do you set sandbox options for a service on NixOS?
---
In the module system: `systemd.services.NAME.serviceConfig.ProtectSystem =
"strict";` (lists for multi-value options, like `SystemCallFilter = [
"@system-service" ];`). Many NixOS service modules already set them.

## nixos-confinement (hard)
What does `systemd.services.NAME.confinement.enable` do on NixOS?
---
Runs the service in an empty `RootDirectory=` where systemd binds only the
Nix store paths of its closure (`confinement.packages` adds more). A chroot
built from the dependency graph.

## protect-home-values (medium)
`ProtectHome=` values `yes`, `read-only` and `tmpfs`?
---
For `/home`, `/root` and `/run/user`: `yes` makes them inaccessible (empty, mode
000), `read-only` keeps them visible but not writable, `tmpfs` mounts an empty
writable tmpfs over them (so single paths can be bound back in).

## read-only-paths
What does `ReadOnlyPaths=` do?
---
Makes the listed paths read-only for the service, even for root in it.

## read-write-paths
What does `ReadWritePaths=` do?
---
Keeps the listed paths writable when the rest is read-only (`ProtectSystem=strict`
or `ReadOnlyPaths=/`).

## inaccessible-paths
What does `InaccessiblePaths=` do?
---
Hides the listed paths: an empty node with no permissions is mounted over each.

## no-exec-paths (medium)
What do `NoExecPaths=` and `ExecPaths=` do?
---
`NoExecPaths=` forbids running programs from those paths (a `noexec` mount).
`ExecPaths=` lets some back in: `NoExecPaths=/` plus `ExecPaths=/nix/store`
allows only store programs.

## missing-path (medium, react)
A service with `ReadWritePaths=/srv/cache` fails to start: `/srv/cache` doesn't
exist. How do you make that path optional?
---
Prefix it with `-`: `ReadWritePaths=-/srv/cache`. Every path list of the
sandbox (`ReadOnlyPaths=`, `InaccessiblePaths=`, `BindPaths=`...) takes `-`.

## bind-paths (medium)
`BindPaths=` and `BindReadOnlyPaths=` syntax?
---
`SOURCE[:DEST[:OPTIONS]]`: bind SOURCE at DEST (the same place if no DEST) in
the service's mount namespace, read-only for the second. OPTIONS: `rbind`
(default) or `norbind`. `-` before SOURCE ignores a missing one.

## temporary-filesystem (medium)
What does `TemporaryFileSystem=/var:ro` do?
---
Mounts an empty tmpfs on `/var` for the service, here read-only. With
`BindReadOnlyPaths=` on top it builds an allow list of what's visible there.

## private-mounts (hard)
What does `PrivateMounts=yes` do?
---
Gives the service its own mount namespace, with propagation to the machine
cut: mounts it makes stay inside. Most path settings imply it.

## directories
Which settings make `/var/lib/N`, `/var/cache/N`, `/var/log/N`, `/run/N` and
`/etc/N` for a service?
---
`StateDirectory=N`, `CacheDirectory=N`, `LogsDirectory=N`, `RuntimeDirectory=N`
and `ConfigurationDirectory=N`. systemd creates them, owned by the service user,
and keeps them writable under `ProtectSystem=strict` (the configuration one is
read-only).

## directories-env (hard)
How does a service learn the paths of its `StateDirectory=` and friends?
---
From environment variables: `$STATE_DIRECTORY`, `$CACHE_DIRECTORY`,
`$LOGS_DIRECTORY`, `$RUNTIME_DIRECTORY`, `$CONFIGURATION_DIRECTORY`
(colon-separated if several).

## runtime-preserve (hard)
When is a `RuntimeDirectory=` removed?
---
When the service stops, unless `RuntimeDirectoryPreserve=yes` (or `restart`,
kept across restarts only).

## dynamic-user-implies (medium)
What does `DynamicUser=yes` turn on besides a temporary user?
---
`ProtectSystem=strict`, `ProtectHome=read-only`, `PrivateTmp=yes`,
`RemoveIPC=yes`, `NoNewPrivileges=yes` and `RestrictSUIDSGID=yes`: the user can
write only its `StateDirectory=` and friends.

## dynamic-user-ids (hard)
Where do the uids of `DynamicUser=yes` come from, and where does its state live?
---
From 61184 to 65519, picked at each start, named after the unit (or `User=`).
Its state lives in `/var/lib/private/N`, with `/var/lib/N` a symlink; systemd
chowns it to the current uid.

## private-users (medium)
What does `PrivateUsers=yes` do?
---
Runs the service in a new user namespace where only root, the service user and
`nobody` are mapped. Its capabilities count only inside: root there can't change
the machine.

## private-devices
What does `PrivateDevices=yes` do?
---
Gives the service a private `/dev` with only pseudo devices (`null`, `zero`,
`random`, `urandom`, `tty`, `pts`...) and drops `CAP_SYS_RAWIO` and `CAP_MKNOD`.

## device-allow (hard)
What do `DevicePolicy=` and `DeviceAllow=` do?
---
A cgroup filter on device access. `DevicePolicy=closed` allows only pseudo
devices, `strict` none; `DeviceAllow=/dev/sda r` (or `block-loop rw`) adds
some. The nodes still exist, but opening them fails.

## private-network
What does `PrivateNetwork=yes` do?
---
Runs the service in a new network namespace with only a loopback device: no
network, but Unix sockets on the file system still work.

## private-ipc (medium)
What does `PrivateIPC=yes` do?
---
Gives the service its own IPC namespace: System V shared memory, semaphores and
message queues, and POSIX message queues are invisible to others.

## joins-namespace-of (hard)
How do two services share one private network?
---
`JoinsNamespaceOf=other.service` on one of them, with `PrivateNetwork=yes` (or
`PrivateTmp=`, `PrivateIPC=`) on both: they share those namespaces.
`NetworkNamespacePath=/run/netns/X` joins a named one.

## ip-filters (medium)
How do `IPAddressAllow=` and `IPAddressDeny=` combine?
---
An eBPF filter on the unit's cgroup: a packet matching the allow list passes,
else one matching the deny list is dropped. `IPAddressDeny=any` with an allow
list gives an allow list. Shortcuts: `any`, `localhost`, `link-local`,
`multicast`.

## socket-bind (hard)
What do `SocketBindAllow=` and `SocketBindDeny=` do?
---
Limit which ports the service may `bind()`, for example `SocketBindDeny=any`
plus `SocketBindAllow=tcp:443` (eBPF on the cgroup).

## restrict-address-families
What does `RestrictAddressFamilies=AF_UNIX AF_INET AF_INET6` do?
---
Lets the service create sockets of those families only; others fail with
`EAFNOSUPPORT`. `none` forbids all sockets.

## restrict-namespaces
What does `RestrictNamespaces=yes` do?
---
Forbids the service to create or join namespaces (`clone`, `unshare`, `setns`).
A list allows some (`net mnt`), `~user` forbids just user namespaces.

## protect-kernel-tunables
What does `ProtectKernelTunables=yes` do?
---
Makes `/proc/sys`, `/sys` and similar read-only for the service: it can read
`sysctl` values but not change them.

## protect-kernel-modules
What does `ProtectKernelModules=yes` do?
---
Drops `CAP_SYS_MODULE` and hides `/usr/lib/modules`: the service can't load or
unload kernel modules, not even through autoloading.

## protect-kernel-logs
What does `ProtectKernelLogs=yes` do?
---
Drops `CAP_SYSLOG` and hides `/dev/kmsg` and `/proc/kmsg`: no reading or
writing the kernel log.

## protect-control-groups
What does `ProtectControlGroups=yes` do?
---
Makes `/sys/fs/cgroup` read-only for the service.

## protect-clock
What does `ProtectClock=yes` do?
---
Forbids changing the system or hardware clock (drops `CAP_SYS_TIME` and
`CAP_WAKE_ALARM`, filters the calls, denies `/dev/rtc`).

## protect-hostname
What does `ProtectHostname=yes` do?
---
Runs the service in its own UTS namespace and blocks `sethostname`: it can't
rename the machine.

## protect-proc (medium)
`ProtectProc=` values `invisible`, `noaccess` and `ptraceable`?
---
Options of the service's `/proc` mount (`hidepid=`): `invisible` hides other
users' processes, `noaccess` shows them but denies their details, `ptraceable`
shows only those it could ptrace. Default `default`: all visible.

## proc-subset (medium)
What does `ProcSubset=pid` do?
---
Mounts the service's `/proc` with only the process folders: `/proc/meminfo`,
`/proc/sys` and the like are gone.

## syscall-filter (medium)
`SystemCallFilter=@system-service` versus `SystemCallFilter=~@mount`?
---
Without `~` it's an allow list: only those calls. With `~` it's a deny list:
everything but those. Several lines add up; an empty one resets.

## syscall-groups (medium)
What are `@system-service`, `@privileged`, `@resources` and `@mount`?
---
systemd's named groups of system calls: what a typical service needs; calls
that need privileges; changing resource limits; mounting.
`systemd-analyze syscall-filter` lists all groups and their calls.

## syscall-default-action (medium)
What happens when a service makes a call its `SystemCallFilter=` forbids?
---
By default the process is killed with `SIGSYS` (status 159, "Bad system call").
`SystemCallErrorNumber=EPERM` makes the call fail instead.

## syscall-log (hard)
What does `SystemCallLog=` do?
---
Logs (to the audit log) the listed calls, or with `~` all but the listed,
without blocking them: a way to learn what a service calls before filtering.

## syscall-architectures (hard)
What does `SystemCallArchitectures=native` do?
---
Forbids system calls through other ABIs, such as 32-bit x86 calls on x86-64,
which filters written for the native ABI would miss.

## lock-personality (hard)
What does `LockPersonality=yes` do?
---
Locks the process's execution domain (`personality(2)`), which old binaries use
to emulate other systems: one less kernel path to attack.

## restrict-realtime (medium)
What does `RestrictRealtime=yes` do?
---
Forbids realtime scheduling (`SCHED_FIFO`, `SCHED_RR`), which could starve the
whole machine.

## restrict-suid-sgid (medium)
What does `RestrictSUIDSGID=yes` do?
---
Forbids creating setuid or setgid files, so a hijacked service can't plant a
backdoor.

## mdwe (medium)
What does `MemoryDenyWriteExecute=yes` do, and what does it break?
---
Forbids memory that is writable and executable at once, or turning writable
memory executable later. It breaks JIT compilers (Java, Node.js, LuaJIT).

## remove-ipc (hard)
What does `RemoveIPC=yes` do?
---
When the service stops, removes the System V and POSIX IPC objects its user
and group own.

## keyring-mode (hard)
What does `KeyringMode=private` do?
---
Gives the service its own kernel session keyring, not linked to the user's, so
secrets in kernel keyrings don't leak between services.

## capability-bounding-syntax (medium)
`CapabilityBoundingSet=CAP_A CAP_B` versus `CapabilityBoundingSet=~CAP_A`?
---
The first keeps only those capabilities; with `~`, all but those. An empty
assignment clears the set (no capabilities at all).

## no-new-privileges-implied (hard)
Which settings turn on `NoNewPrivileges=yes` by themselves?
---
For non-root services: `SystemCallFilter=`, `SystemCallArchitectures=`,
`RestrictAddressFamilies=`, `RestrictNamespaces=`, `PrivateDevices=`,
`ProtectKernel*=`, `MemoryDenyWriteExecute=`, `LockPersonality=`, and others
that need seccomp; also `DynamicUser=`.

## umask
What does `UMask=0077` do in a unit?
---
Sets the service's file creation mask: its new files are only for its owner
(`600`, folders `700`). The default is `0022`.

## root-directory (medium)
`RootDirectory=` versus `RootImage=`?
---
`RootDirectory=/srv/root` runs the service chrooted into a folder, `RootImage=`
into a disk image. `ExecStart=` and its libraries must exist inside;
`BindReadOnlyPaths=` brings paths in.

## mount-api-vfs (hard)
What does `MountAPIVFS=yes` do?
---
Mounts `/proc`, `/sys`, `/dev` and `/run` in the service's root folder: needed
with `RootDirectory=`, where they would be missing.

## restrict-file-systems (hard)
What does `RestrictFileSystems=` do?
---
Lets the service open files only on the listed file system types (eBPF LSM),
for example `RestrictFileSystems=ext4 tmpfs proc`.

## list-reset (medium, react)
A drop-in adds `ReadWritePaths=/srv/b`, but the service still may write `/srv/a`
from the unit file. Why, and how do you replace the list?
---
List settings add up across the unit and its drop-ins. An empty assignment
first resets it: `ReadWritePaths=` then `ReadWritePaths=/srv/b`.
