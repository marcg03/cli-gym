# Answer: Find why a service ignores its new slice

```sh
systemctl show -p ControlGroup report     # /system.slice/report.service
systemctl restart report
```

- systemd: `daemon-reload` re-reads the files, but the slice is applied when the unit
  starts. Until then, the setting and the real cgroup disagree.
- `/proc/PID/cgroup` is the kernel's answer, and shows where the process really is.
- Limits are different: a changed `MemoryMax=` applies to the running unit.

**Remember:** a new `Slice=` needs a restart, not only `daemon-reload`.
