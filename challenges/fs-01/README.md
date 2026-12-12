# Answer: Make a filesystem

```sh
mkfs.ext4 -L data /dev/vda
blkid /dev/vda
```

- `mkfs.xfs -L`, `mkfs.btrfs -L` and `mkfs.vfat -n` set the label on the others.
- `e2label /dev/vda name` relabels ext4 later. `wipefs -a dev` erases a filesystem's
  signature.

**Remember:** `mkfs.ext4 -L label dev`.
