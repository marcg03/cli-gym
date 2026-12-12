# Answer: Decrypt as the host, with its SSH key

```sh
SOPS_AGE_KEY=$(ssh-to-age -private-key -i etc/ssh/ssh_host_ed25519_key) \
  sops -d secrets/xandikos.yaml > xandikos.yaml
```

- The recipient was converted with `ssh-to-age`, so the file is encrypted to an
  age (X25519) key; the SSH key must be converted the same way to decrypt.
  `SOPS_AGE_SSH_PRIVATE_KEY_FILE` doesn't help here: it is for files encrypted to
  the SSH key itself (`ssh-ed25519 ...` recipients).
- sops-nix does this conversion at boot from `sops.age.sshKeyPaths`.

**Remember:** `SOPS_AGE_KEY=$(ssh-to-age -private-key -i key) sops -d file`.
