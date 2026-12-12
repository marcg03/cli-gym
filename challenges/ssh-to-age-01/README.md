# Answer: Turn an SSH host key into an age key

```sh
ssh-to-age -i ssh_host_ed25519_key.pub -o recipient.txt
```

- An ed25519 SSH key can be converted to an age (X25519) key. sops-nix uses
  this: every host already has an SSH host key, so its age recipient for
  `.sops.yaml` comes for free, and nothing new has to be copied to the host.
- `ssh-keyscan host | ssh-to-age` gets it from a running machine.

**Remember:** `ssh-to-age < host_key.pub`.
