# Answer: Unblock a process stuck on a disk

```sh
ps -eo pid,stat,wchan:30,cmd | grep dd     # D: uninterruptible sleep
cat /proc/$(pgrep -x dd)/stack             # waiting in the block layer
dmesg | grep blocked                       # INFO: task dd:412 blocked for more than 10 seconds
dmsetup info                               # slow: State: SUSPENDED
dmsetup resume slow
```

- State `D` is a process inside the kernel waiting for I/O. Signals, even SIGKILL,
  wait until it returns: fix what it waits for (a disk, an NFS server, a suspended
  device-mapper device, a frozen filesystem with `fsfreeze -u`).
- After `kernel.hung_task_timeout_secs` (120 by default), the kernel logs it with
  a call trace. D processes also count in the load average.

**Remember:** unkillable process in state `D`: `/proc/PID/stack`, `dmesg`, then the
device.
