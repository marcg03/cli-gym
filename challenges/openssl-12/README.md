# Answer: Get a certificate's SHA-256 fingerprint

```sh
openssl x509 -in site.pem -noout -fingerprint -sha256 > out.txt
```

- Without `-sha256` you get SHA-1 (older default). Browsers and pinning
  configs show SHA-256.
- It hashes the certificate, not the key: a renewed certificate with the
  same key gets a new fingerprint. For the key, hash `-pubkey` output.

**Remember:** `openssl x509 -noout -fingerprint -sha256`: hash of the whole certificate (DER).
