# systemd tools and the cgroup tree

## pid1
What is PID 1 on a systemd machine?
---
systemd itself: the first process, which starts and supervises every unit and
adopts orphaned processes.

## systemd-run
What does `systemd-run cmd` do?
---
Runs `cmd` as a transient service with a name like `run-u123.service`, with logging and
resource control; nothing is written to disk.

## run-scope (medium)
`systemd-run cmd` versus `systemd-run --scope cmd`?
---
Without `--scope`, systemd starts the command as a service in the background.
With `--scope`, your shell runs it in the foreground inside a new scope unit.

## run-properties (medium)
How do you give a transient unit settings like a memory limit?
---
`-p`: `systemd-run -p MemoryMax=200M cmd`. Add `--wait` or `-t` to wait for it,
`--user` for your own manager.

## slices
Which slices exist by default?
---
`-.slice` (the root), with `system.slice` (services), `user.slice` (login
sessions) and `machine.slice` (VMs and containers) under it.

## slice-names (medium)
Where does `app-web.slice` sit in the tree?
---
Under `app.slice`: a dash in a slice name is a level of the hierarchy.

## cgls
How do you see which processes belong to which unit?
---
`systemd-cgls` shows the cgroup tree; `systemd-cgtop` shows resource use per
group, like top.

## analyze-critical-chain (medium)
What does `systemd-analyze critical-chain` show?
---
The chain of units that held up the boot, each with when it became active and
how long it took.

## analyze-verify
What does `systemd-analyze verify file.service` do?
---
Checks a unit file for mistakes without starting it.

## analyze-security (hard)
What does `systemd-analyze security name` show?
---
How exposed a service is: each sandboxing setting it lacks, with an overall
score.

## delta (hard)
What does `systemd-delta` show?
---
Unit and config files that are overridden, extended by drop-ins, or masked.

## generators (hard)
What is a systemd generator?
---
A small program run at boot and on `daemon-reload` that writes units into
`/run/systemd/generator`, such as turning `/etc/fstab` into mount units.

## tmpfiles-line (medium)
What do the fields of a tmpfiles.d line mean: `d /run/app 0755 app app 10d`?
---
Type (`d` folder), path, mode, user, group, age: files older than 10 days in it
are removed by `systemd-tmpfiles --clean`.

## tmpfiles-types (medium)
Common tmpfiles.d types `f`, `L` and `z`?
---
`f` create a file, `L` create a symlink, `z` set mode and owner on an existing
path.

## coredumpctl (medium)
Where do core dumps go on systemd, and how do you read them?
---
To `systemd-coredump`; `coredumpctl list` lists them, `coredumpctl gdb PID`
opens one in gdb.

## hostnames
Which three hostnames does `hostnamectl` know?
---
Static (yours, in `/etc/hostname`), transient (the kernel's current name,
which DHCP can set) and pretty (free text like "Marc's Laptop", in
`/etc/machine-info`). While a static name is set, the transient one isn't
used.

## hostname-kernel (medium)
Where does the hostname actually live?
---
In kernel memory, one per UTS namespace (`uname -n`,
`/proc/sys/kernel/hostname`). At boot systemd reads `/etc/hostname` and
calls `sethostname(2)`; nothing is saved back to disk.

## hostname-nixos (medium, react)
On NixOS, why does editing `/etc/hostname` fail?
---
It's a link into the read-only Nix store, built from
`networking.hostName`. Change the option and rebuild (or set a transient
name for now).

## hostname-stale (medium, react)
You changed the hostname but your bash prompt (`\h`) still shows the old one.
Why?
---
Programs read the hostname when they start and keep it. The kernel itself
barely uses it (NFS, some logs). Start a new shell (`exec bash`).
