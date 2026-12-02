# Answer: Set a value only on some hosts

```nix
allowedUDPPorts = lib.mkIf config.isLighthouse [ 4242 ];
```

- `mkIf cond value` defines the value only when `cond` is true; otherwise the
  module defines nothing for that option, and other modules or the default decide.
- It's lazy in the right way: the condition may read other options without
  causing infinite recursion.

**Remember:** `lib.mkIf config.x value`.
