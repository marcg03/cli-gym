# Answer: Remove a flake name

```sh
nix registry remove old-project
```

- It edits ~/.config/nix/registry.json. Entries of the system registry
  (/etc/nix/registry.json) come from the NixOS config, not from this command.

**Remember:** `nix registry remove <name>`.
