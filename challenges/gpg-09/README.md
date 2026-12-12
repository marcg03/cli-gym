# Answer: Export your public key

```sh
gpg -a --export marc@example.org > marc.asc
```

- `--export` writes public keys only; `--export-secret-keys` is the secret one,
  for backups. `-a` makes it text you can paste.
- `--export-ssh-key` prints an authentication subkey as an SSH public key.

**Remember:** `gpg -a --export who > who.asc`.
