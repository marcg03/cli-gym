# Answer: List namespaces

```sh
lsns -t net -n -o NS,PID | awk -v h="$(readlink /proc/1/ns/net | tr -dc 0-9)" '$1 != h { print $2 }' | head -1 > out.txt
```

```
        NS TYPE NPROCS PID USER COMMAND
4026531840 net     98   1 root /run/current-system/systemd/lib/systemd/systemd
4026532310 net      1 412 root sleep infinity
```

- `lsns` lists each namespace with how many processes use it and the lowest PID.
  `-t` picks a type: net, mnt, pid, uts, ipc, user, cgroup, time.
- `ls -l /proc/PID/ns/` shows a process's namespaces: two processes share one when
  the numbers match.

**Remember:** `lsns -t net`.
