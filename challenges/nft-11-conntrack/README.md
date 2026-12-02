# Answer: Read the connection tracking limit

```sh
sysctl -n net.netfilter.nf_conntrack_max > out.txt
sysctl net.netfilter.nf_conntrack_max      # the limit
sysctl net.netfilter.nf_conntrack_count    # in use now
conntrack -L                               # the tracked connections
```

- Stateful rules (`ct state established`) and NAT need conntrack to remember every
  connection. When the table is full, new connections are dropped and the kernel
  logs "nf_conntrack: table full, dropping packet": a classic on busy servers.
- The fix: raise the limit, or shorten timeouts.

**Remember:** `nf_conntrack_max` and `nf_conntrack_count`.
