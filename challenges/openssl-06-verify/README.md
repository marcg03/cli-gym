# Answer: Find the certificate a CA signed

```sh
openssl verify -CAfile ca.pem b.pem      # b.pem: OK
```

- `verify` checks the signature chain up to a trusted CA (and dates).
  Intermediates go in `-untrusted chain.pem`.

**Remember:** `openssl verify -CAfile ca.pem cert.pem`.
