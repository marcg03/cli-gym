# Answer: Restrict a user by host with access.conf

```
-:bob:ALL EXCEPT 10.0.0.0/8
+:ALL:ALL
```

- Each line: `+` or `-`, then users, then origins, separated by `:`. The first
  line that matches both decides, so the rule goes above `+:ALL:ALL`. Or two
  lines: `+:bob:10.0.0.0/8` then `-:bob:ALL`.
- Users: names, `(group)`, `ALL`, `EXCEPT`. Origins: host names, addresses,
  networks (`10.0.0.0/8`), `LOCAL` (no remote host), ttys, `ALL`.
- Test without logging in: `pamtester -I rhost=10.1.2.3 sshd bob acct_mgmt`.
- The file is read at each login: no restart. Here the stack names it with
  `accessfile=`: NixOS's linux-pam looks for its default in the store.

**Remember:** `-:bob:ALL EXCEPT 10.0.0.0/8` in `access.conf`, above `+:ALL:ALL`.
