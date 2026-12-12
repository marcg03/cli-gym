# Answer: Decrypt one value

```sh
sops -d --extract '["restic"]["password"]' secrets/passwords.yaml > restic-password.txt
```

- `--extract` takes a path of keys in this bracket form. It prints a string
  value bare, which is what a service's `passwordFile` wants.
- sops-nix does the same for each `sops.secrets."restic/password"`, with `/`
  separating the keys.

**Remember:** `sops -d --extract '["a"]["b"]' file`.
