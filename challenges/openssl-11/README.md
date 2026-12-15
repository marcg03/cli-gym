# Answer: Find certificates about to expire

```sh
for c in certs/*.pem; do
  openssl x509 -in "$c" -noout -checkend 2592000 > /dev/null || echo "$c"
done > out.txt
```

- 30 days = 2592000 seconds. It prints `Certificate will expire` or `will
  not expire`; the exit status is what scripts use (monitoring, cron).
- `-enddate` prints `notAfter=...` for humans; `-dates` both ends.
- Expiry is checked against the local clock: a wrong clock breaks TLS too.

**Remember:** `openssl x509 -checkend SECONDS` exits 1 if the certificate expires within that time.
