# Answer: Decrypt a file with a password

```sh
openssl enc -d -aes-256-cbc -pbkdf2 -in secret.enc -out secret.txt
```

- `-d` decrypts with the same cipher and options. Leaving out `-pbkdf2` (or
  adding it) on one side gives "bad decrypt". `-pass pass:X`, `env:VAR` or
  `file:PATH`; prompting is the safest.

**Remember:** `openssl enc -d -<cipher> -pbkdf2`.
