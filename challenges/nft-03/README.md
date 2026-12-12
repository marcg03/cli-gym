# Answer: Add a firewall table

```sh
nft add table inet filter
nft list tables
```

- A table alone does nothing: chains in it hook into the traffic.

**Remember:** `nft add table family name`.
