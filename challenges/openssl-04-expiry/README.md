# Answer: Read when a certificate expires

```sh
openssl x509 -in site.pem -noout -enddate      # -dates for both ends
openssl x509 -in site.pem -noout -checkend 604800   # fails if < 7 days left
```

- `-noout` skips printing the PEM itself; `-text` shows everything.

**Remember:** `openssl x509 -noout -enddate`, `-checkend`.
