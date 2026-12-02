# Answer: Read a certificate

```sh
ssh-keygen -Lf id_ana-cert.pub
```

- `-L` shows a certificate: key ID, signing CA, validity, principals, and
  options such as `force-command` or `source-address`. A login refused with a
  certificate is often a principal or validity mismatch.

**Remember:** `ssh-keygen -Lf cert`.
