# Answer: Find the key for a certificate

```sh
openssl x509 -in server.pem -noout -pubkey
openssl pkey -in k2.key -pubout            # same output = matching pair
echo k2.key > out.txt
```

- A certificate holds the public key; compare it with the public half of
  each private key (hash both with `sha256sum` for a short comparison).

**Remember:** compare `x509 -pubkey` with `pkey -pubout`.
