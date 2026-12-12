# Answer: Encrypt a file for someone

```sh
gpg -e -r alin@example.org -o deploy.txt.gpg deploy.txt
```

- `-e` encrypts to each `-r` recipient (name, email or fingerprint). Add
  `-r` yourself too if you want to read it later.
- Without `-o` the output is `deploy.txt.gpg` anyway; `-a` would make it text.

**Remember:** `gpg -e -r who file`.
