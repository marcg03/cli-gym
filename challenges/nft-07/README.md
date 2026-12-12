# Answer: Drop traffic to a port

```sh
nft add rule inet filter input tcp dport 8080 drop
nft -a list chain inet filter input        # -a shows each rule's handle
nft delete rule inet filter input handle 4 # remove one by handle
```

- `add` appends, `insert` puts the rule first. Rules run in order and the first
  verdict (`accept`, `drop`, `reject`) ends it.
- `drop` makes clients wait for a timeout, `reject` refuses at once.
- To keep rules: save `nft list ruleset` to `/etc/nftables.conf`, load with
  `nft -f`.

**Remember:** `nft add rule fam table chain tcp dport N drop`.
