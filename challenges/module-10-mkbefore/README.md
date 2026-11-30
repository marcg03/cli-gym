# Answer: Put a list entry first

```nix
substituters = lib.mkBefore [ "https://cache.nixos-cuda.org" ];
```

- Without it, the order depends on how the modules are imported (later imports
  can come first), which is fragile.
  `mkBefore` (priority 500) and `mkAfter` (1500) pin a definition to the front
  or the back; plain ones sit in between (1000).
- `lib.mkOrder n` takes any number.

**Remember:** `lib.mkBefore` / `lib.mkAfter` for list order.
