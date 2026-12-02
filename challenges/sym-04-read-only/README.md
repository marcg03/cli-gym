# Answer: Write to a read-only filesystem

```sh
findmnt /data              # ... ro,...
mount -o remount,rw /data
```

- Root can't write to a filesystem mounted `ro`. Permissions don't matter.
- In the wild, it is often the kernel that remounted it read-only after disk
  errors (`errors=remount-ro` for ext4). Then `dmesg` shows why, and the disk
  needs an `fsck` before you remount it.

**Remember:** "Read-only file system": `findmnt`, `dmesg`, then `mount -o remount,rw`.
