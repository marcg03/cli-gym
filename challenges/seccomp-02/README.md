# Answer: Fix a service killed by its syscall filter

```sh
systemctl status worker        # code=killed, signal=SYS
journalctl -k | grep -i audit  # the denied call: syscall=230 (clock_nanosleep)
systemctl cat worker           # SystemCallFilter=~@reboot @swap @mount clock_nanosleep nanosleep
systemctl edit --runtime worker
#   [Service]
#   SystemCallFilter=
#   SystemCallFilter=~@reboot @swap @mount
systemctl restart worker
```

- A process killed by SIGSYS ("Bad system call", status 31/SYS) made a call its
  seccomp filter forbids. The audit log or `strace -f` names the call.
- An empty `SystemCallFilter=` resets the list, so the drop-in replaces it instead
  of adding to it. `systemd-analyze syscall-filter @mount` lists a group.
- `ausyscall 230` or `scmp_sys_resolver 230` turn the number into a name.

**Remember:** status `SYS`: a seccomp filter. Find the call, loosen the filter.
