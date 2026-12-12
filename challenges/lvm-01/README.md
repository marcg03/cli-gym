# Answer: List the logical volumes

```sh
lvs --noheadings -o lv_name data | tr -d ' ' > out.txt
```

- Plain `lvs` lists the volumes of every group; naming the group (`lvs data`)
  keeps only its own. `-o lv_name` picks the column, `--noheadings` drops the header.
- The other layers: `pvs` (physical volumes, the disks given to LVM), `vgs` (volume
  groups, their pooled space); `lsblk` shows the volumes under their disks.
- LVM puts disks in a pool and cuts volumes out of it, which you can grow, move or
  snapshot later without repartitioning.

**Remember:** `lvs VG -o lv_name --noheadings`.
