# running commands with limits

## service-or-scope (react)
You want to run one command with a memory limit: a compile in your dev shell, or a backup that
outlives the terminal. Scope or service?
---
- Compile: scope (`systemd-run --user --scope -p ...`). Your shell starts it, so it keeps your
  folder, variables, screen and Ctrl-C.
- Backup: service (no `--scope`). systemd starts it, away from your
  terminal, with the output in the journal.

Neither needs a unit file.

## who-starts (medium)
After `systemd-run --scope make`, which process is the parent of `make`?
---
Your shell. `systemd-run` asks systemd for a scope around its own PID, then turns into `make`
(`exec`): same PID, and `make`'s exit status is what you get.

Without `--scope`, the parent is systemd.

## per-process-or-group
`ulimit -v` and `MemoryMax=` both limit memory. What does each one count?
---
Both are enforced by the kernel.

- `ulimit` (rlimits): one process at a time, address space. Children inherit the limit, each
  with a count of its own.
- `MemoryMax=` (cgroup): memory really used, by all processes of the group together.

## percent (react)
On an 8 CPU machine, what do `CPUQuota=50%` and `MemoryMax=50%` allow?
---
- `CPUQuota=50%`: half of **one** CPU. Half the machine would be `400%`.
- `MemoryMax=50%`: half of the machine's **whole** RAM.

## scope-settings (medium, react)
`systemd-run --scope -p Nice=10 cmd` fails with `Unknown assignment`. Which settings does a scope
take?
---
Those that act on the cgroup from outside (`MemoryMax=`, `CPUQuota=`, `TasksMax=`...), plus
`RuntimeMaxSec=` and `OOMPolicy=`.

`Nice=`, `LimitNOFILE=` or `PrivateNetwork=` are set up in a process just before the command
starts, and in a scope systemd doesn't start it. `systemd-run` has `--nice=` for that, and
`prlimit --nofile=N cmd` works inside.

## oom-policy (medium, react)
One compiler of a limited `make` goes over `MemoryMax=`. What gets killed?
---
- Kernel: one process of the group, usually the biggest.
- systemd: notices, and by default (`OOMPolicy=stop`) ends the rest of the scope too.
  `OOMPolicy=continue` leaves the rest running.

`systemctl status NAME.scope` then says `Result: oom-kill`.

## own-systemd (medium)
Which limits can you set with `systemd-run --user`, without root?
---
Memory, CPU share and quota, and number of tasks: the system's systemd hands those controllers
to yours (`Delegate=`). Pinning to CPUs is not handed over by default: `AllowedCPUs=` is
accepted without an error and does nothing. `taskset -c 0 cmd` does it per process.

## nproc (hard, react)
`make -j$(nproc)` in a group with `CPUQuota=100%`, on 8 CPUs: how many jobs?
---
One with coreutils 9.8 or later, whose `nproc` reads the quota from `cpu.max`. Eight with an
older one. Many programs count CPUs themselves and ignore the quota: they start 8 threads
that take turns on one CPU's worth of time.

## leaving-the-group (medium, react)
You start a program in a scope with `MemoryMax=`. One of its children ends up in another scope,
without the limit. How, and is it a bug?
---
Not a bug. A child starts in its parent's cgroup, but a cgroup is a place, not a lock:

- The child, or a program acting for it, asks systemd for a new scope. systemd makes it beside the
  old one, in a slice, never inside another scope. tmux does this for every pane.
- Kernel: limits come from where the process is now and the groups above it.

So a limit on a slice above both scopes still holds.

## limited-client (medium, react)
`systemd-run --scope -p MemoryMax=1G docker run ...` starts a container that ignores the limit. So
does a `tmux new-session` run that way while a tmux server is running. Why?
---
Both commands are only clients: they ask a server that is already running, outside your scope, to
start the process. A child starts in the cgroup of the process that forks it, here the server.

Put the limit where the server starts things: `docker run --memory=1g`, or a tmux server of its own
(`tmux -L NAME`) in a limited slice.
