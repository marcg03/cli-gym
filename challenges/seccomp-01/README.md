# Answer: Check if a process is sandboxed by seccomp

```sh
awk '/^Seccomp:/ { print $2 }' /proc/$(systemctl show -p MainPID --value worker)/status > out.txt
grep Seccomp /proc/$(pidof sleep)/status     # Seccomp: 2   Seccomp_filters: 1
systemd-analyze security worker               # an exposure score, setting by setting
```

- seccomp limits the system calls a process may make: 0 off, 1 strict (read, write,
  exit only), 2 filter (a BPF program decides per call).
- systemd sets one with `SystemCallFilter=`; Docker, Chrome and OpenSSH use their
  own. `NoNewPrivs: 1` in the same file usually comes with it.

**Remember:** `Seccomp:` in `/proc/PID/status`.
