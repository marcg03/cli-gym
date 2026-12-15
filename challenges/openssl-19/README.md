# Answer: Get the public key from a private key

```sh
openssl pkey -in server.key -pubout -out server.pub
```

- `pkey` works for every key type (RSA, EC, Ed25519); `-text -noout` shows
  the numbers, `-check` validates the key, `-traditional` writes the old
  `BEGIN RSA PRIVATE KEY` (PKCS#1) form instead of PKCS#8.
- From a certificate: `openssl x509 -in cert.pem -noout -pubkey`.

**Remember:** `openssl pkey -in KEY -pubout` prints the public key.
