# Answer: Make a logical volume

```sh
pvcreate /dev/vda /dev/vdb
vgcreate data /dev/vda /dev/vdb
lvcreate -L 700M -n web data
lvs
```

- LVM has three layers: physical volumes (disks), a volume group (their pooled
  space) and logical volumes (block devices cut from the pool).
- 700 MiB doesn't fit on one 512 MiB disk, so `web` spans both.
- The volume appears as `/dev/data/web` (also `/dev/mapper/data-web`).
- `pvs`, `vgs` and `lvs` list each layer.

**Remember:** `pvcreate`, `vgcreate name disks...`, `lvcreate -L size -n name vg`.
