# Answer: Unmount a busy filesystem

```sh
umount /mnt                 # target is busy
fuser -vm /mnt              # who uses it: sleep (c = its current directory)
lsof +f -- /mnt             # the same with lsof
systemctl stop indexer      # or kill the PID
umount /mnt
```

- A filesystem is busy while any process has a file open on it, or its current
  directory there (often your own shell: `cd /` first).
- `umount -l` detaches it now and finishes when it's free: handy, but the disk
  stays in use.

**Remember:** "target is busy": `fuser -vm dir` or `lsof +f -- dir`.
