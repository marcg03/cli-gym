# Answer: Masquerade outgoing traffic

```sh
nft add table ip nat
nft add chain ip nat postrouting '{ type nat hook postrouting priority srcnat; }'
nft add rule ip nat postrouting oifname "dummy0" masquerade
sysctl -w net.ipv4.ip_forward=1      # needed for a router, not for the rule
```

- Masquerade rewrites the source address of packets going out to the address of
  the outgoing interface, so a private network (containers, VMs, a LAN) can reach
  out. `snat to 1.2.3.4` uses a fixed one, `dnat to` in prerouting forwards ports in.
- NAT chains see only the first packet of each connection: conntrack handles the rest.

**Remember:** a `nat` chain on `postrouting`, `oifname x masquerade`.
