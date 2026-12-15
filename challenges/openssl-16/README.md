# Answer: Take the key out of a PKCS#12 file

```sh
openssl pkcs12 -in bundle.p12 -passin pass:gym -nocerts -noenc -out key.pem
```

- Without `-noenc` (old: `-nodes`) the key comes out encrypted with a new
  passphrase you get asked for.
- `-clcerts` only the client (leaf) certificate, `-cacerts` only the chain.
- The output has `Bag Attributes` lines before the PEM; `openssl pkey -in
  key.pem -out clean.pem` drops them.

**Remember:** `openssl pkcs12 -in F.p12 -nocerts -noenc` prints the key; `-nokeys` the certificates.
