# Answer: Log in with a certificate

```sh
ssh-keygen -s ca -I root -n ops -V +1d ~/.ssh/id_ed25519.pub
ssh ops@localhost          # offers id_ed25519-cert.pub automatically
```

- The server's `TrustedUserCAKeys` accepts any key with a valid certificate
  whose principals include the login name. No per-user `authorized_keys`, and
  access expires by itself.

**Remember:** server: `TrustedUserCAKeys`; cert principal = login.
