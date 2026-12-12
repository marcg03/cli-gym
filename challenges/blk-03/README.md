# Answer: Read a disk's I/O counters

```sh
awk '{ print $1 }' /sys/block/vda/stat > out.txt
cat /sys/block/vda/stat             # reads, merged, sectors, ms, writes...
grep ' vda ' /proc/diskstats        # the same for all disks
iostat -x 1                         # (sysstat) rates per second, %util, await
```

- These counters are what `iostat`, `vmstat` and monitoring agents read. A high
  `await` (time per request) points at a slow or overloaded disk.

**Remember:** `/sys/block/<disk>/stat`, `/proc/diskstats`, `iostat -x`.
