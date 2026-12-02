# Answer: List the firewall tables

```sh
nft list tables     # table inet web, table ip legacy...
```

- nftables is the Linux firewall. Rules sit in chains, chains in tables; each
  table has a family: `ip` (IPv4), `ip6`, `inet` (both), and more.
- Tools like Docker, firewalld or NixOS make their own tables.

**Remember:** `nft list tables`.
