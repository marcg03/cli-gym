# Answer: Read a process's real and effective uid

```sh
pid=$(systemctl show -p MainPID --value worker)   # or: pgrep -x sleep
grep -E '^(Uid|Gid)' /proc/$pid/status    # Uid: real effective saved filesystem
ps -o pid,ruser,euser,suser,comm -p "$pid"
awk '/^Uid:/ { print $2; print $3 }' /proc/$pid/status > out.txt
```

- Permission checks use the effective uid; the real uid says who started it.
  A setuid program has real = you, effective = the owner.
- POSIX: real, effective, saved. Linux only: the filesystem uid.

**Remember:** `grep Uid /proc/PID/status`: real, effective, saved, fs.
