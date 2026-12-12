# Answer: Read a certificate

```sh
ssh-keygen -Lf id_ana-cert.pub | sed -n '/Principals:/,/Critical/p' | sed '1d;$d' | tr -d ' \t' > out.txt
```

- `-L` shows a certificate: key ID, signing CA, validity, principals, and
  options such as `force-command` or `source-address`. A login refused with a
  certificate is often a principal or validity mismatch.

**Remember:** `ssh-keygen -Lf cert`.
