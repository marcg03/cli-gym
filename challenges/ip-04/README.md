# Answer: Change the gateway of an existing route

```sh
ip route replace 192.168.50.0/24 via 10.1.2.254 dev lo
```

- `ip route add` for a prefix that has a route fails: `RTNETLINK answers:
  File exists`. `del` then `add` works but leaves a gap; `replace` is atomic.
- `change` modifies an existing route only. A route's key is prefix,
  table, metric (and TOS): two routes can share a prefix with different
  `metric`s.
- Like every ip change, it is gone after a reboot: persist it in the
  network config (NixOS `networking.interfaces.<if>.ipv4.routes`).

**Remember:** `ip route replace` changes a route in place (or adds it if missing).
