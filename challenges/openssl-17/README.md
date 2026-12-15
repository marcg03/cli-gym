# Answer: Verify a certificate through an intermediate CA

```sh
openssl verify -CAfile root.pem -untrusted inter.pem leaf.pem > out.txt
```

- `-CAfile` holds what you trust (trust anchors); `-untrusted` holds
  certificates that may complete the chain but aren't trusted on their own.
  With only `-CAfile root.pem`, it fails: `unable to get local issuer
  certificate`.
- Servers must send their intermediates; a missing one breaks clients that
  don't cache them (curl error 60).

**Remember:** `openssl verify -CAfile ROOT -untrusted INTERMEDIATES CERT` builds the chain.
