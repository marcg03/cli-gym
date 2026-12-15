# Answer: Bundle a certificate and key for import

```sh
openssl pkcs12 -export -in site.pem -inkey site.key -out site.p12 -passout pass:gym
```

- PKCS#12 (`.p12`, `.pfx`) holds a key, its certificate and optionally the
  chain (`-certfile chain.pem`), encrypted with a password.
- `-passout pass:X`, `env:VAR`, `file:PATH` pass the password without a
  prompt (`pass:` shows it in `ps`). `-name` sets a friendly name.

**Remember:** `openssl pkcs12 -export -in CERT -inkey KEY -out FILE.p12` makes a PKCS#12 bundle.
