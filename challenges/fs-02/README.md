# Answer: Mount a filesystem

```sh
mkdir -p /mnt/data
mount /dev/vda /mnt/data
findmnt /mnt/data
umount /mnt/data      # "target is busy": lsof +D /mnt/data or fuser -m finds who
```

- The folder must exist. `mount` detects the filesystem type; `-t` forces one and
  `-o ro,noatime...` sets options.

**Remember:** `mount dev dir`, `findmnt` to see it.
