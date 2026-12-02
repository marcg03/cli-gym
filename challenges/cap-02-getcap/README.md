# Answer: Read a file's capabilities

```sh
getcap /root/pinger              # /root/pinger cap_net_admin,cap_net_raw=ep
getcap -r /usr/bin 2>/dev/null   # every file with capabilities under a folder
getcap -r /run/wrappers/bin      # on NixOS: ping and friends get theirs here
```

- Capabilities split root's power into pieces. A file can carry some, granted to
  whoever runs it: a safer setuid.
- `e` effective, `p` permitted, `i` inheritable. `ep` is the usual: active at once.
- `getpcaps PID` or `grep Cap /proc/PID/status` (decode with `capsh --decode=`)
  show a running process's.

**Remember:** `getcap file`.
