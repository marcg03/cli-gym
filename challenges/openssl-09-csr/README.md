# Answer: Create a signing request

```sh
openssl req -new -newkey ed25519 -nodes -keyout shop.key -subj /CN=shop.gym -out shop.csr
openssl req -in shop.csr -noout -text
```

- A CSR carries the public key and requested names to a CA, which returns the
  signed certificate; the key never leaves your machine.

**Remember:** `openssl req -new -key|-newkey ... -subj`.
