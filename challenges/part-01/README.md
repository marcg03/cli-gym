# Answer: Read a partition table

```sh
lsblk -nro TYPE /dev/vda | grep -c part > out.txt
fdisk -l /dev/vda     # the table: type (gpt or dos) and one line per partition
lsblk /dev/vda        # vda1, vda2, vda3 under vda
```

- `fdisk -l` without a device lists every disk. `parted /dev/vda print` and
  `sgdisk -p /dev/vda` show the same.

**Remember:** `fdisk -l dev`.
