# Answer: Encrypt a file with a passphrase

```sh
gpg -c notes.txt            # asks; writes notes.txt.gpg
gpg -d notes.txt.gpg        # decrypt
```

- `-c` (`--symmetric`) needs only a passphrase. Non-interactive:
  `--batch --pinentry-mode loopback --passphrase X` (ends up in history).

**Remember:** `gpg -c file`, `gpg -d file.gpg`.
