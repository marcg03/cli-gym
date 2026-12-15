# Answer: Route one source address through its own gateway

```sh
ip route add default via 10.1.2.254 dev lo table 100
ip rule add from 10.1.2.4 table 100
```

- Policy routing: the kernel walks `ip rule` (priority order: local, then
  yours, then main, then default) and uses the first table that has a route.
- `ip route show table 100` shows the table, `ip rule show` the rules,
  `ip route get 8.8.8.8 from 10.1.2.4` tests it.
- Names for tables go in `/etc/iproute2/rt_tables`. Typical use: two uplinks,
  replies leaving by the link they came in on.

**Remember:** Put the route in its own table (`table 100`) and point a rule at it: `ip rule add from ADDR table 100`.
