# Answer: Find which config value wins

```sh
ssh -G db1 | awk '$1 == "user" {print $2}' > out.txt
ssh -G db1 | grep -E '^(user|port|hostname) '
```

- For each option, the *first* value found wins, reading the file top to
  bottom. `Host *` at the top sets `User deploy` before `Host db1` is reached,
  so the user is `deploy`; the port is `2222` (db1 comes before db*). Put
  `Host *` defaults at the end.
- `ssh -G host` prints the resolved config without connecting.

**Remember:** first match wins; `Host *` goes last; `ssh -G host`.
