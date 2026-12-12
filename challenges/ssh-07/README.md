# Answer: Add a host alias

```
Host build
    HostName 10.0.7.5
    Port 2200
    User ci
    IdentityFile ~/.ssh/id_ci
```

- `Host` is the name you type, `HostName` the real address. scp, rsync and git
  use the alias too. Add `IdentitiesOnly yes` to stop ssh trying every agent key.

**Remember:** `Host alias` + `HostName`, `User`, `Port`, `IdentityFile`.
