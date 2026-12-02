# Answer: Read the firewall rules

```sh
nft list ruleset | sed -n 's/.*dport \([0-9]*\) drop.*/\1/p' > out.txt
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
