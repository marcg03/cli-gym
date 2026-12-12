# Answer: Use the name of a submodule

```nix
type = lib.types.attrsOf (lib.types.submodule ({ name, ... }: {
  options.root = lib.mkOption { type = lib.types.str; default = "/srv/${name}"; };
}));
```

- A submodule can be a module function; inside `attrsOf`, it gets `name`,
  the attribute name it sits under. NixOS uses it for `users.users.<name>`
  and `services.nginx.virtualHosts.<name>`.

**Remember:** `submodule ({ name, ... }: { ... })`.
