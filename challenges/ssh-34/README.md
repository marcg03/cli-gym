# Answer: Trust a server's host key ahead of time

```sh
ssh-keyscan -p 2222 localhost >> ~/.ssh/known_hosts
```

- Entries for a port other than 22 are written `[localhost]:2222`.
- keyscan trusts whatever answers: compare the fingerprints
  (`ssh-keygen -lf <(ssh-keyscan host)`) with ones you got another way.
- `StrictHostKeyChecking accept-new` adds unknown keys on first connect but
  still refuses changed ones; `yes` refuses unknown hosts outright.

**Remember:** `ssh-keyscan HOST` prints a server's host keys as known_hosts lines.
