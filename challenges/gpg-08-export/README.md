# Answer: Share your public key

```sh
gpg --armor --export marc@gym.local > marc.asc
```

- Without `--armor` the export is binary. `--export-secret-keys` is for your
  own backups only.

**Remember:** `gpg -a --export id`.
