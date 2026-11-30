# Answer: Decrypt a file

```sh
gpg -o orders.csv -d orders.csv.gpg      # -d alone prints to stdout
```

- gpg finds the matching secret key itself. `-o` names the output; without it,
  `gpg file.gpg` also decrypts to `file`.

**Remember:** `gpg -o out -d file.gpg`.
