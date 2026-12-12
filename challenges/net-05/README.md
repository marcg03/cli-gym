# Answer: Give an interface an address

```sh
ip addr add 10.9.0.1/24 dev dummy0
ip link set dummy0 up
ip -br addr          # one line per interface
```

- `ip addr del` removes it, `ip addr flush dev x` removes all.
- Not kept across reboots: that's the network manager's job (systemd-networkd,
  NetworkManager, `/etc/network/interfaces`).

**Remember:** `ip addr add addr/len dev x`, `ip link set x up`.
