# systemd-nspawn

## what
What is `systemd-nspawn`?
---
systemd's container tool: runs a command or boots an init (`-b`) in a folder or
disk image, with mount, PID, UTS and IPC namespaces, a fresh `/dev` and
`/proc`, reduced capabilities and a seccomp filter. The network is shared
unless asked.

## os-tree (react)
Why does nspawn say a folder "doesn't look like it has an OS tree"?
---
It wants `/usr/lib/os-release` or `/etc/os-release` inside. Any file system made
by `debootstrap`, `pacstrap`, `dnf --installroot` or Nix has one.

## boot (medium)
`systemd-nspawn -D DIR cmd` versus `systemd-nspawn -b -D DIR`?
---
The first runs one command (nspawn is PID 1, or the command with
`--as-pid2`). `-b` runs the tree's init (systemd) as PID 1, booting a whole OS
you can `machinectl login` to.

## network (medium)
nspawn's network options?
---
Default: the host's network. `--private-network`: only `lo`. `-n`
(`--network-veth`): a veth pair to the host (`ve-NAME`). `--network-bridge=BR`,
`--network-zone=`, `--network-interface=` move or plug devices.

## images (medium)
Where does `machinectl` look for container images?
---
In `/var/lib/machines/` (folders, raw images or btrfs subvolumes):
`machinectl start NAME` boots one through `systemd-nspawn@NAME.service`, with
settings in `/etc/systemd/nspawn/NAME.nspawn`.

## machinectl
What does `machinectl` do?
---
Manages containers and VMs registered with `systemd-machined`: `list`,
`status`, `shell`, `login`, `poweroff`, `terminate`, plus image commands
(`list-images`, `pull-tar`, `clone`, `remove`).

## user-ns (hard)
How does `nspawn -U` map users?
---
`--private-users=pick` picks a free 64K range of uids (above 524288) from a hash
of the machine name, and maps the container's 0..65535 onto it. File ownership
is shifted with an idmapped mount, or once by chown.
