# Answer: Change a kernel setting

```sh
sysctl -w net.ipv4.ip_forward=1
echo 1 > /proc/sys/net/ipv4/ip_forward      # the same
```

- The change lasts until the next reboot.
- `ip_forward=1` lets the machine route packets between its interfaces: needed
  for a router, NAT, or containers reaching the network.

**Remember:** `sysctl -w key=value` changes a value now.
