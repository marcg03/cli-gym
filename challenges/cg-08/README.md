# Answer: Move a process into a cgroup

```sh
pgrep -fx 'sleep 4242' > /sys/fs/cgroup/lab/cgroup.procs
```

- Kernel: writing a PID to `cgroup.procs` moves that process, and reading the file
  lists the members. A process is in exactly one cgroup, so it leaves its old one.
- `>` doesn't erase the other members: each write is a request to the kernel, not
  file content. It takes one PID per write.
- Its children that already run stay where they are.

**Remember:** `echo PID > /sys/fs/cgroup/GROUP/cgroup.procs`.
