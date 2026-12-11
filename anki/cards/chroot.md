# chroot and pivot_root

## chroot
What does `chroot(2)` change?
---
Only the calling process's root folder (`/` for path lookups), inherited by its
children. Mounts, PIDs and everything else stay shared.

## escape (medium)
Why is chroot not a security boundary?
---
A process with `CAP_SYS_CHROOT` (root) can chroot again into a subfolder while
keeping a handle above it, then walk `..` back to the real root. Use
`pivot_root` in a mount namespace, and drop root, to confine.

## pivot-root (medium)
What does `pivot_root NEW PUT_OLD` do?
---
Makes NEW the root mount of the current mount namespace and moves the old root
to PUT_OLD (a folder under NEW). After unmounting PUT_OLD, the old filesystem
is unreachable. Containers start this way.

## pivot-rules (hard)
What must hold for `pivot_root` to work?
---
NEW must be a mount point (bind it onto itself), neither NEW nor the current
root may be shared mounts, and PUT_OLD must be under NEW. It doesn't work on an
initramfs root (rootfs) before Linux 7.0: there, `switch_root` deletes and
moves instead. Since 7.0 rootfs sits on nullfs, so `pivot_root` works too.

## readlink-root
How can you tell a process's root folder?
---
`readlink /proc/PID/root`: `/srv/jail` for a chroot in your mount namespace,
`/` for a process whose namespace was pivoted.

## missing-loader (medium, react)
Why does running a file that exists say `No such file or directory`?
---
The kernel couldn't find its ELF interpreter (the dynamic loader named in the
binary, see `readelf -l`), as happens in a chroot without the libraries. `ldd`
lists what is needed.
