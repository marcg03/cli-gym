# Answer: Block addresses with a set

```sh
nft add set inet filter blocked '{ type ipv4_addr; }'
nft add element inet filter blocked '{ 10.0.0.5, 10.0.0.6 }'
nft add rule inet filter input ip saddr @blocked drop
nft add element inet filter blocked '{ 10.0.0.7 }'    # block one more: no new rule
```

- One rule matches the whole set in one lookup, however big it is. Add
  `flags interval;` for ranges, `timeout 1h` for entries that expire (fail2ban).

**Remember:** `nft add set ...`, then `ip saddr @set drop`.
