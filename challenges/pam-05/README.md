# Answer: Test a remote login with pamtester

```sh
for u in $(cat users.txt); do
  if pamtester -I rhost=10.1.2.3 sshd "$u" acct_mgmt >/dev/null 2>&1; then echo "$u"; fi
done > out.txt
```

- `-I item=value` sets a PAM item before the operations, as the real program
  would: `rhost` (the remote host, which sshd sets), `tty`, `ruser`.
- `pam_access` reads `access.conf`: `+` or `-`, users (`(group)` for a group),
  origins (address, network, `LOCAL`, `ALL`), first match wins. alice is in
  wheel, so the first line refuses her; carol only matches `ALL`.
- Here the stack names the file with `accessfile=`: NixOS's linux-pam looks for
  its default `/etc/security/access.conf` in the store.

**Remember:** `pamtester -I rhost=HOST SERVICE USER acct_mgmt`.
