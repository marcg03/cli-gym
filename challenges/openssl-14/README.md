# Answer: Sign a request with your own CA

```sh
openssl x509 -req -in shop.csr -CA ca.pem -CAkey ca.key -days 90 -out shop.pem
```

- `-req` makes x509 read a request. A serial number is generated (or kept
  with `-CAserial`/`-CAcreateserial`).
- Extensions from the CSR are dropped unless `-copy_extensions copy` (or
  given with `-extfile`): add SANs when signing.
- `openssl ca` is the fuller tool with a database of issued certificates.

**Remember:** `openssl x509 -req -in CSR -CA ca.pem -CAkey ca.key -days N -out cert.pem`.
