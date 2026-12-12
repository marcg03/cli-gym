# Answer: Read a certificate's names

```sh
openssl x509 -in site.pem -noout -ext subjectAltName | tail -n +2 | sed 's/^ *//' > out.txt
```

- The names a certificate is valid for are in `subjectAltName`; the CN is
  ignored by browsers. `-ext` prints one extension, `-text` all of them.

**Remember:** `openssl x509 -noout -ext subjectAltName`.
