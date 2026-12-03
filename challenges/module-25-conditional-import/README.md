# Answer: Import a module only sometimes

Import it always; the module itself decides with `mkIf`:

```nix
imports = [ ./monitoring.nix ];
```

- `imports` is resolved before `config` exists, so it can't depend on
  config. Only `specialArgs` (never `_module.args`) may be used there.
- Hence NixOS imports every module all the time and each one guards
  itself with `config = lib.mkIf cfg.enable { ... }`.

**Remember:** imports can't read config; gate with `mkIf` inside.
