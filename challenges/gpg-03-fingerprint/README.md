# Answer: Get a key's fingerprint for scripts

```sh
gpg --with-colons --fingerprint alin@example.org | awk -F: '$1 == "fpr" { print $10; exit }' > fingerprint.txt
```

- `--with-colons` prints stable, colon-separated records meant for scripts:
  `pub`, `fpr` (field 10 is the fingerprint), `uid`, `sub`. The first `fpr` is
  the primary key's, the next ones belong to subkeys.
- `gpg --fingerprint` is the human form, in groups of four.

**Remember:** `--with-colons`, `fpr` field 10.
