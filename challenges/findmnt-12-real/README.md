# Answer: Hide the pseudo filesystems

```sh
findmnt --real        # filesystems on a device
findmnt --pseudo      # proc, sysfs, cgroup2, tmpfs, devpts...: kept in memory
```

- Most of the mount table is pseudo filesystems. `--real` cuts it to the disks.

**Remember:** `findmnt --real`, `--pseudo`.
