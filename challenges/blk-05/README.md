# Answer: Erase filesystem signatures

```sh
wipefs /dev/vda       # lists the signatures and where they are
wipefs -a /dev/vda    # erases them all
```

- Old signatures (a filesystem, LVM, RAID, a partition table) make `mkfs`, `pvcreate`
  and installers refuse a disk, or udev assemble things you didn't ask for.
- `wipefs` erases only the few bytes that identify them: quick, but the data
  stays. Use `blkdiscard` or a full overwrite to destroy the data.

**Remember:** `wipefs -a dev`.
