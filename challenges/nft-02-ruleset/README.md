# Answer: Read the firewall rules

```sh
nft list ruleset    # every table, chain and rule
```

```
table inet guard {
        chain input {
                type filter hook input priority filter; policy accept;
                tcp dport 2375 drop
        }
}
```

- Read each rule as "match, then verdict": TCP to port 2375, drop it.

**Remember:** `nft list ruleset`.
