# Answer: Declare an option per name

```nix
options.sites = lib.mkOption {
  type = lib.types.attrsOf (lib.types.submodule {
    options = {
      root = lib.mkOption { type = lib.types.str; };
      forceSSL = lib.mkOption { type = lib.types.bool; default = true; };
    };
  });
  default = { };
};
```

- `attrsOf (submodule { ... })` is how NixOS declares `services.nginx.virtualHosts.<name>`,
  `users.users.<name>` and `services.nebula.networks.<name>`: each value is a small
  module of its own, with options and defaults.
- A submodule can also be a function `{ name, ... }:` to use its own key.

**Remember:** `types.attrsOf (types.submodule { options = ...; })`.
