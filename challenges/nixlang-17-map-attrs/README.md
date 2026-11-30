# Answer: Transform each value of a set

```nix
builtins.mapAttrs (name: svc: svc.port + 1000) (import ./data.nix)
```

- `mapAttrs` calls the function with the name and the value of each attribute.

**Remember:** `builtins.mapAttrs (name: value: ...)`.
