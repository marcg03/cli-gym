# Answer: Allow a port through the firewall

```sh
nft add rule inet filter input tcp dport 443 accept
nft list chain inet filter input
```

- `add rule family table chain match verdict`. Matches: `tcp dport`, `udp dport`,
  `ip saddr`, `iifname`. Verdicts: `accept`, `drop`, `reject`.
- Accept rules matter when the chain's policy is `drop`.

**Remember:** `nft add rule fam table chain tcp dport N accept`.
