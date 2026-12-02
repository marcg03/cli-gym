# Answer: Infinite recursion in a module

```nix
config = lib.mkIf config.isLighthouse { allowedUDPPorts = [ 4242 ]; };
```

- To know which options a module defines, Nix must evaluate its `config`. A
  plain `if` on `config` needs the final config first: infinite recursion.
- `mkIf` keeps the shape of the attribute set known and only delays the
  condition, so the module system can still merge everything.

**Remember:** `if config.x` around `config` = infinite recursion; use `mkIf`.
