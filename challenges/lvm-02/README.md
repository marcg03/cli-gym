# Answer: Make a physical volume

```sh
pvcreate /dev/vda
pvs
```

- `pvcreate` writes an LVM label to the disk (or a partition of type 8e00).
  `pvremove` takes it off.

**Remember:** `pvcreate dev`.
