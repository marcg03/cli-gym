# Answer: Read a device-mapper table

```sh
dmsetup ls          # every device-mapper device
dmsetup table data > out.txt  # 0 131072 linear 253:0 65536
dmsetup info data
```

- device-mapper is the kernel layer under LVM, LUKS (dm-crypt), dm-raid, dm-cache,
  snapshots and multipath. Each device is a table of lines:
  start length target args, in 512-byte sectors.
- Here: sectors 0 to 131071 map to vda (253:0), from its sector 65536 on.

**Remember:** `dmsetup ls`, `dmsetup table name`.
