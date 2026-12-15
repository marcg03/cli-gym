# Answer: See every interface and its addresses at a glance

```sh
ip -br addr > out.txt
```

- `ip addr` (`ip a`) shows everything: flags, MTU, MAC, each address with
  its scope and lifetimes. `-br` keeps name, state and addresses.
- `ip -br link` does the same for links (name, state, MAC).
- Here sandbox addresses live on `lo`, the only interface of this network
  namespace. The kernel keeps them; ip only asks via netlink.

**Remember:** `ip -br` (`-brief`) prints one line per interface: name, state, addresses.
