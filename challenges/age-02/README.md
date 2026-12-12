# Answer: Get the public key back

```sh
age-keygen -y key.txt > recipient.txt
```

- `-y` derives the public key (recipient) from a secret key file. The comment
  in the file says the same, but comments can be wrong or missing.
- Recipients are what goes into `.sops.yaml`.

**Remember:** `age-keygen -y key.txt`.
