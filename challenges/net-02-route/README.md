# Answer: Add a route

```sh
ip route add 192.168.50.0/24 via 10.9.0.254 dev dummy0
ip route                       # the table
ip route get 192.168.50.7      # which route a given address takes
```

- `ip route add default via GW` sets the default gateway. The gateway must be
  reachable on a connected network, or you get "Nexthop has invalid gateway".
- `ip route get` answers "why does this traffic go there" in one line.

**Remember:** `ip route add net via gw`, `ip route get addr`.
