# Answer: Sign a user certificate

```sh
ssh-keygen -s ca -I ana -n ana -V +52w id_ana.pub    # writes id_ana-cert.pub
```

- `-s` signing CA key, `-I` key ID (shows in server logs), `-n` principals
  (allowed logins), `-V` validity. Servers trust the CA once with
  `TrustedUserCAKeys` instead of collecting every user's key; `-h` signs host
  keys the same way.

**Remember:** `ssh-keygen -s ca -I id -n principals -V +52w key.pub`.
