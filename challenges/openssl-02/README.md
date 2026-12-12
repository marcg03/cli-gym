# Answer: Generate a private key

```sh
openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:3072 -out server.key
openssl genpkey -algorithm ed25519 -out server.key
```

- `genpkey` makes any key type; `pkey -in K -noout -text` inspects one.

**Remember:** `openssl genpkey -algorithm ...`.
