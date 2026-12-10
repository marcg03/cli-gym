# Answer: List the logical volumes

```sh
lvs --noheadings -o lv_name data | tr -d ' ' > out.txt
pvs     # physical volumes: the disks given to LVM
vgs     # volume groups: their pooled space
lvs     # logical volumes: the parts you use, as /dev/<vg>/<lv>
lsblk   # shows them too, under their disks
```

- Plain `lvs` lists the volumes of every group; naming the group (`lvs data`)
  keeps only its own.
- LVM puts disks in a pool and cuts volumes out of it, which you can grow, move or
  snapshot later without repartitioning.

**Remember:** `pvs`, `vgs`, `lvs`.
