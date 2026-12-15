# Answer: List one interface's IPv4 addresses

```sh
ip -4 -o addr show dev lo | awk '{print $4}' > out.txt
```

- `-4` / `-6` limit to one family; `-o` (`-oneline`) puts each address on
  one line (field 4 is `address/prefix`), ready for awk.
- `ip -j addr show dev lo` gives JSON for jq:
  `jq -r '.[].addr_info[] | "\(.local)/\(.prefixlen)"'`.
- `secondary` marks extra addresses in a subnet that already has one.

**Remember:** `ip -4 -o addr show dev IF`: IPv4 only, one address per line.
