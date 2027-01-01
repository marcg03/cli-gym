# Answer: Stop a command after a time, with all it started

```sh
systemd-run --scope -p RuntimeMaxSec=2 ./test.sh
```

- `timeout` signals the command and its process group. The server left that group
  (`setsid`), so the signal misses it.
- No process can leave its cgroup by itself that way: systemd signals all that is in
  the scope.
- A server left from `timeout`: `pkill -f 'sleep 7171'`.

**Remember:** `timeout` ends a process group, `RuntimeMaxSec=` the whole cgroup.
