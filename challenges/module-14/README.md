# Answer: Declare an enable switch

```nix
options.backup.enable = lib.mkEnableOption "restic backups";
```

- `mkEnableOption "x"` is shorthand for a bool option, default `false`, with the
  description "Whether to enable x.". Every `services.*.enable` is one.
- `lib.mkPackageOption pkgs "restic" { }` is the twin for a `package` option.

**Remember:** `lib.mkEnableOption "what"`.
