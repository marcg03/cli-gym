# Answer: Create an nftables chain

```sh
nft add table inet filter
nft add chain inet filter input '{ type filter hook input priority 0; policy accept; }'
nft list ruleset
```

- A table groups chains for a family: `ip`, `ip6`, `inet` (both), `arp`, `bridge`,
  `netdev`. Its name is yours.
- A base chain hooks into the kernel's path: `prerouting`, `input`, `forward`,
  `output`, `postrouting`. Without a hook, a chain only runs when jumped to.
- `policy drop` on input locks you out unless a rule accepts your connection first.

**Remember:** `nft add chain fam table name '{ type filter hook input priority 0; }'`.
