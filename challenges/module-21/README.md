# Answer: Replace an upstream module

```nix
disabledModules = [ ./upstream/motd.nix ];
imports = [ ./my-motd.nix ];
```

- `disabledModules` drops a module from the evaluation, options and all, so
  a replacement can declare the same options. In NixOS, name the module by
  its path under `nixos/modules`, such as
  `"services/networking/ssh/sshd.nix"`.
- Typical use: take a module from nixpkgs-unstable while on stable.

**Remember:** `disabledModules` + `imports` = swap a module.
