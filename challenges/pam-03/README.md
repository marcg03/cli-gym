# Answer: Test passwords with pamtester

```sh
for p in $(cat candidates.txt); do
  if echo "$p" | pamtester login dave authenticate; then echo "$p" > out.txt; fi
done
```

- `pamtester SERVICE USER OPERATION...` runs the stack of
  `/etc/pam.d/SERVICE` the way a program would: `authenticate` runs the `auth`
  lines, `acct_mgmt` the `account` lines, `open_session` and `close_session` the
  `session` lines, `chauthtok` the `password` lines. Several operations run in
  order.
- It reads the password from standard input when that is not a terminal.
  `-v` prints each step.
- Each wrong password takes about two seconds: `pam_unix` waits after a
  failure (its `nodelay` option turns that off).

**Remember:** `echo PW | pamtester SERVICE USER authenticate`.
