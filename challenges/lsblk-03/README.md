# Answer: See what is on each disk

```sh
lsblk -ndo FSTYPE /dev/vdb > out.txt
lsblk -f        # NAME FSTYPE LABEL UUID MOUNTPOINTS for every disk
```

- An empty FSTYPE means nothing recognizable: a blank disk, or one that holds
  something lsblk doesn't know.
- Values you will meet: ext4, xfs, btrfs, vfat, swap, crypto_LUKS (encrypted),
  LVM2_member (LVM), linux_raid_member (RAID).

**Remember:** `lsblk -f`.
