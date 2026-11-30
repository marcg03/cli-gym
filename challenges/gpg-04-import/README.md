# Answer: Import someone's public key

```sh
gpg --import ana.asc
gpg --fingerprint ana@gym.local
gpg --with-colons --fingerprint ana@gym.local    # machine-readable
```

- Check the fingerprint with its owner over another channel before trusting a
  key. `--with-colons` is the stable format for scripts (`fpr` lines).

**Remember:** `gpg --import`, `--fingerprint`, `--with-colons`.
