# Answer: Hide the pseudo filesystems

```sh
findmnt -rn --real -o TARGET > out.txt
findmnt --real        # filesystems on a device
findmnt --pseudo      # proc, sysfs, cgroup2, tmpfs, devpts...: kept in memory
```

- Most of the mount table is pseudo filesystems. `--real` cuts it to the disks.

**Remember:** `findmnt --real`, `--pseudo`.
