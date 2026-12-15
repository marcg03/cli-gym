# Answer: Generate a random secret

```sh
openssl rand -hex 32 > secret.txt
```

- It reads the kernel's random generator (getrandom) through OpenSSL's
  CSPRNG: fine for keys, tokens, passwords.
- `openssl rand -base64 24` gives 32 characters; `-out FILE` writes raw
  bytes.

**Remember:** `openssl rand -hex N` prints N random bytes as hex; `-base64` as base64.
