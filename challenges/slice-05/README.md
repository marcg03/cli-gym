# Answer: Give several services one shared memory limit

```sh
systemctl set-property batch.slice MemoryMax=200M
```

- systemd writes the limit to the slice's folder:
  `/sys/fs/cgroup/batch.slice/memory.max`.
- Kernel: a limit covers everything below the group, so one service may use 150 MiB
  if the other uses 50. When they go over together, the kernel kills a process
  in either one.
- The same as a file, `/etc/systemd/system/batch.slice`, with `MemoryMax=200M` under
  `[Slice]`.

**Remember:** a limit on the slice is shared by all its units.
