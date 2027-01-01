# Answer: Raise the limit of a command that is running

```sh
systemctl set-property encode.scope MemoryMax=300M
```

- systemd writes the new value to the cgroup's `memory.max`, and the kernel uses it from
  then on. The processes notice nothing.
- It works for the other limits too (`CPUQuota=`, `TasksMax=`), and to lower them.
- `systemctl show -p MemoryMax,MemoryCurrent encode.scope` shows the limit and the use.

**Remember:** `systemctl set-property NAME.scope MemoryMax=...` on a running command.
