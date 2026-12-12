# Answer: Unmount a filesystem

```sh
umount /mnt/data      # or umount /dev/vda
findmnt /mnt/data     # nothing
```

- It's `umount`, without the n. Unmount before you unplug or reformat a disk, so
  everything is written.
- "target is busy" means a process still uses it, maybe your own shell: `cd /`.

**Remember:** `umount dir`.
