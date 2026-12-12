# Answer: Decrypt a sops file

```sh
sops -d secrets/passwords.yaml > passwords.yaml
```

- sops encrypts the values and keeps the keys readable, so diffs and reviews
  still make sense. `sops secrets/passwords.yaml` opens it decrypted in
  `$EDITOR` and encrypts again on save.
- It looks for age keys in `~/.config/sops/age/keys.txt`, then in
  `$SOPS_AGE_KEY_FILE` and `$SOPS_AGE_KEY`.

**Remember:** `sops -d file`; keys in `~/.config/sops/age/keys.txt`.
