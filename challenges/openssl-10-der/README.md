# Answer: Convert a certificate to DER

```sh
openssl x509 -in site.pem -outform DER -out site.der
openssl x509 -inform DER -in site.der -noout -text     # read it back
```

- PEM is base64 between `-----BEGIN` lines; DER is the raw binary (Java and
  Windows tools like it). `-inform`/`-outform` switch.

**Remember:** `-inform`/`-outform DER|PEM`.
