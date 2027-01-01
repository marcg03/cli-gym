# Answer: List block devices

```sh
lsblk -dn -o NAME > out.txt
```

- `lsblk` shows block devices as a tree: a disk, its partitions, then any LUKS
  or LVM devices on top of them. `-d` (`--nodeps`) keeps only the top level,
  `-n` drops the header, `-o` picks columns.
- `-d` does not mean "disks only": loop devices (`loop`) and DVD drives (`rom`)
  are top level too, so it lists them. What a device is stands in the `TYPE`
  column. Disks only: `lsblk -dno NAME,TYPE | awk '$2 == "disk"'`.

**Remember:** `lsblk -d` is the top level of the tree, not "disks only"; `TYPE`
says which are disks.
