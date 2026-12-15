# Answer: Make a certificate valid for several names

```sh
openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:P-256 -noenc \
  -keyout cert.key -out cert.pem -days 365 -subj /CN=shop.gym \
  -addext 'subjectAltName=DNS:shop.gym,DNS:www.shop.gym,IP:127.0.0.1'
```

- Browsers and most TLS clients ignore the CN and check only the SAN list;
  a certificate without SANs fails with "no alternative names".
- `-x509` makes `req` sign it itself instead of writing a request;
  `-noenc` (old: `-nodes`) leaves the key unencrypted.
- `openssl x509 -in cert.pem -noout -ext subjectAltName` checks the result.

**Remember:** Names go in the subjectAltName extension: `-addext 'subjectAltName=DNS:a,DNS:b,IP:1.2.3.4'`.
