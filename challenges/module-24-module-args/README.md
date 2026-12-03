# Answer: Give every module an argument

```nix
_module.args.domain = "example.org";
```

- `_module.args` adds arguments for every module, from inside the
  configuration. NixOS passes `pkgs` this way.
- `specialArgs` (given to evalModules or nixosSystem) does the same from
  outside, and is the only way for an argument used in `imports`:
  `_module.args` there is infinite recursion.

**Remember:** `_module.args.x` from a module, `specialArgs` from outside.
