# Answer: Switch a process's root with pivot_root

```sh
unshare -m sh -c '
  mount --bind /srv/jail /srv/jail     # pivot_root needs a mount point
  cd /srv/jail
  pivot_root . oldroot                 # new root here, old one at /oldroot
  exec /bin/sh -c "umount -l /oldroot; exec sleep 1000"' &
```

- `pivot_root NEW PUT_OLD` swaps the root mount of the mount namespace: unlike
  chroot it changes mounts, not just one process's view, and once the old root
  is unmounted there is no way back. Containers start this way.
- NEW must be a mount point (hence the bind) and not shared.

**Remember:** Bind, `pivot_root . oldroot`, `umount -l /oldroot`.
