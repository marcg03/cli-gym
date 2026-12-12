# Answer: Encrypt a file to a public key

```sh
age -R recipient.txt -o wifi.txt.age wifi.txt
```

- `-r age1...` takes a public key on the command line, `-R file` reads them from
  a file; repeat either to encrypt for several people at once.
- Only the matching secret key can decrypt it, not even you.

**Remember:** `age -r <age1...> -o out.age in`.
