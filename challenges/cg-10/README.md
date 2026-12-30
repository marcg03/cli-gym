# Answer: Cap the number of processes in a cgroup

```sh
echo 20 > /sys/fs/cgroup/lab/pids.max
```

- Kernel: every limit is a file you write to. The next `fork` over it fails with
  `Resource temporarily unavailable`; nothing is killed.
- `pids.current` is the count now. Threads count too.
- systemd's `TasksMax=20` ends up in this same file.

**Remember:** `pids.max` stops fork bombs; `TasksMax=` in systemd.
