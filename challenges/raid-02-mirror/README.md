# Answer: Make a RAID 1 mirror

```sh
mdadm --create /dev/md0 --level=1 --raid-devices=2 /dev/vda /dev/vdb
cat /proc/mdstat         # md0 : active raid1 vdb[1] vda[0] ... [UU]
mdadm --detail /dev/md0
```

- RAID 1 writes everything to both disks: one can die without losing data. RAID 0
  stripes (fast, no safety), 5 and 6 add parity across 3 or 4+ disks, 10 is
  mirrors of stripes.
- The array is a block device: put a filesystem, LVM or LUKS on it.
- To assemble it at boot: `mdadm --detail --scan >> /etc/mdadm.conf`.

**Remember:** `mdadm --create /dev/mdN --level=1 --raid-devices=2 disks...`.
