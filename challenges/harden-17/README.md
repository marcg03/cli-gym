# Answer: Let a service bind port 80 without root

```sh
journalctl -u app       # PermissionError: [Errno 13] Permission denied
systemctl edit app       # in the editor, add:
#   [Service]
#   AmbientCapabilities=CAP_NET_BIND_SERVICE
systemctl restart app
```

- Ambient capabilities are kept across exec by a program that isn't root, so
  `nobody` can bind ports below 1024.
- Pair it with `CapabilityBoundingSet=CAP_NET_BIND_SERVICE` to make sure it
  gets nothing more.

**Remember:** `AmbientCapabilities=` hands a capability to a non-root service.
