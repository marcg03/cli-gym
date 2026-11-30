# Answer: Turn an SSH private key into an age identity

```sh
ssh-to-age -private-key -i ssh_host_ed25519_key -o key.txt
```

- `-private-key` converts the secret half: an `AGE-SECRET-KEY-1...` that
  decrypts whatever was encrypted to the converted public key. sops-nix does
  this at boot with `sops.age.sshKeyPaths`.
- The SSH key must have no passphrase.

**Remember:** `ssh-to-age -private-key -i key`.
