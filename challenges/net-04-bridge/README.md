# Answer: Make a bridge

```sh
ip link add br0 type bridge
ip link set dummy0 master br0
ip link set dummy1 master br0
ip link set br0 up
bridge link        # the ports of each bridge
```

- A bridge is a virtual switch: its ports share one network. VMs and containers
  plug into one, and the host's address goes on the bridge, not on its ports.
- `ip link set x nomaster` detaches a port.

**Remember:** `ip link add br0 type bridge`, `ip link set x master br0`.
