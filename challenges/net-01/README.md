# Answer: List the network interfaces

```sh
ip -br link | awk '{ print $1 }' > out.txt
ip link          # every interface, its state and MAC address
ip -br link      # one short line each
```

- `lo` is the loopback (127.0.0.1), always there. `eth0`, `enp3s0`, `wlan0` are
  cards; virtual ones come from VPNs, containers and bridges.

**Remember:** `ip link`, `ip -br link`.
