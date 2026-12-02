# Answer: Find the certificate a CA signed

```sh
for f in a.pem b.pem c.pem; do if openssl verify -CAfile ca.pem $f >/dev/null 2>&1; then echo $f; fi; done > out.txt
openssl verify -CAfile ca.pem b.pem      # b.pem: OK
```

- `verify` checks the signature chain up to a trusted CA (and dates).
  Intermediates go in `-untrusted chain.pem`.

**Remember:** `openssl verify -CAfile ca.pem cert.pem`.
