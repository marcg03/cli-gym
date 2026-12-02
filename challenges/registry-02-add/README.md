# Answer: Give a flake a short name

```sh
nix registry add tools "path:$PWD/tools"
```

- It writes ~/.config/nix/registry.json. The target can be any flake
  reference: `github:owner/repo`, `git+file:///...`, `path:/...`.
- On NixOS, `nix.registry.<name>.flake = inputs.<name>;` adds it to the system
  registry instead.

**Remember:** `nix registry add <name> <flake>`.
