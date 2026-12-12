# Answer: Read the RAID status

```sh
awk '/^md0/ { print $4 }' /proc/mdstat > out.txt
cat /proc/mdstat
# md0 : active raid1 vdb[1] vda[0]
#       65472 blocks super 1.2 [2/2] [UU]
```

- One line per array: state, level, members. `[UU]` means both disks up, `_`
  marks a missing one. A resync or rebuild shows a progress bar.

**Remember:** `cat /proc/mdstat`.
