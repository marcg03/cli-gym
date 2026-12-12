# Answer: Find a firewall rule that blocks a port

```sh
ss -ltn | grep 8080                   # listening: not the service
nft list ruleset                      # table inet hardening: tcp dport 8000-8999 drop
nft -a list chain inet hardening early
nft delete rule inet hardening early handle 5
```

- A connection that hangs (timeout) rather than "Connection refused": something
  drops the packets. Refused means nothing listens.
- Every table hooks in on its own: a drop in any of them wins, whatever the others
  accept. Read the whole `nft list ruleset`, not only the table you know.
- Docker, firewalld and the NixOS firewall each add their own tables.

**Remember:** listening but hanging: `nft list ruleset`, look for drops.
