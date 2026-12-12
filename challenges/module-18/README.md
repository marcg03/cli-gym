# Answer: A settings option (RFC 42)

```nix
options.app.settings = lib.mkOption {
  type = lib.types.submodule {
    freeformType = (pkgs.formats.json { }).type;
    options.port = lib.mkOption { type = lib.types.port; default = 8080; };
  };
  default = { };
};
```

- RFC 42: one `settings` option that maps to the program's config file,
  instead of one NixOS option per setting. `freeformType` accepts keys
  nobody declared; the few declared options get types, defaults and docs.
- The module then writes the file with
  `(pkgs.formats.json { }).generate "app.json" cfg.settings`. There are
  also `formats.yaml`, `toml`, `ini`, `keyValue`.

**Remember:** `freeformType = (pkgs.formats.X { }).type`.
