# Answer: Find the failed disk of an array

```sh
mdadm --detail /dev/md0 | awk '/faulty/ { print $NF }' > out.txt
cat /proc/mdstat          # md0 : active raid1 vdb[1](F) vda[0] ... [U_]
mdadm --detail /dev/md0   # State : clean, degraded ... faulty /dev/vdb
```

- In `/proc/mdstat`, `(F)` marks a failed member and `[U_]` shows which slots are
  up. `mdadm --monitor` (or the mdmonitor service) can mail you when it happens.
- Match the name to a physical disk with `ls -l /dev/disk/by-id/` or
  `smartctl -i /dev/vdb` before you pull one.

**Remember:** `cat /proc/mdstat`: `(F)` and `[U_]`.
