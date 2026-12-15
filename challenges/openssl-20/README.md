# Answer: Find the file that matches a signature

```sh
for f in downloads/*.tar; do
  if openssl dgst -sha256 -verify vendor.pub -signature release.sig "$f" > /dev/null 2>&1; then basename "$f"; fi
done > out.txt
```

- Signing: `openssl dgst -sha256 -sign key.pem -out file.sig file`.
- A signature proves who made the file, a checksum only that it wasn't
  damaged (anyone can recompute a checksum).
- For Ed25519 keys use `openssl pkeyutl -sign -rawin` instead of dgst.

**Remember:** `openssl dgst -sha256 -verify PUB -signature SIG FILE` checks a signature (exit 0, `Verified OK`).
