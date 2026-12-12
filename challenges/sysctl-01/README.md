# Answer: Read a kernel setting

```sh
sysctl -n kernel.pid_max > out.txt      # same as: cat /proc/sys/kernel/pid_max
```

- sysctl reads and writes `/proc/sys`: dots become slashes. `-a` lists all,
  `-n` prints only the value.

**Remember:** `sysctl -n key` = `/proc/sys/...`.
