# Answer: Let a service bind a low port

```sh
journalctl -u web      # PermissionError: [Errno 13] Permission denied (binding port 80)
systemctl edit --runtime web
#   [Service]
#   AmbientCapabilities=CAP_NET_BIND_SERVICE
systemctl restart web
```

- A normal user can't bind ports below 1024. Give the service just that power
  with `AmbientCapabilities=` instead of running it as root.
- Other fixes: a port above 1024 behind a proxy, `setcap` on the binary, or
  `sysctl net.ipv4.ip_unprivileged_port_start=80`.

**Remember:** "Permission denied" binding a port: `CAP_NET_BIND_SERVICE`.
