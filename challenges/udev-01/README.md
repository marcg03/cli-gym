# Answer: Find a filesystem by UUID

```sh
echo /dev/disk/by-uuid/$(blkid -s UUID -o value /dev/vda) > out.txt
blkid /dev/vda                 # UUID="..." TYPE="ext4"
ls -l /dev/disk/by-uuid/       # one link per filesystem, to ../../vda
lsblk -f
```

- Device names like `vda` or `sda` depend on the order disks are found, and can
  change. A filesystem's UUID is written in the filesystem itself, so it doesn't.
- udev makes the links in `/dev/disk/by-uuid/`, `by-label/`, `by-id/` and
  `by-path/`. Use them, or `UUID=...`, in `/etc/fstab`.

**Remember:** `blkid` or `lsblk -f` for UUIDs, `/dev/disk/by-uuid/` for stable paths.
