# Answer: Test the account step with pamtester

```sh
for u in $(cat users.txt); do
  if ! pamtester login "$u" acct_mgmt >/dev/null 2>&1; then echo "$u"; fi
done > out.txt
```

- `acct_mgmt` runs only the `account` lines: no password asked. `pam_unix`
  refuses there an expired account (dave: `chage -E`) and a password that must
  be changed first (erin: `chage -d 0`, "new authentication token required").
- carol's password is locked (`passwd -l`), which is the `auth` step's
  business: her account step passes, but no password ever will.

**Remember:** `pamtester SERVICE USER acct_mgmt`.
