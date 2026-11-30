# Answer: Decrypt a file sent to you

```sh
gpg -d -o letter.txt letter.txt.gpg
```

- `-d` finds the right secret key by itself; a passphrase-protected key asks
  gpg-agent, which shows pinentry and then caches the passphrase.
- Without `-o` the plain text goes to the terminal.

**Remember:** `gpg -d -o out file.gpg`.
