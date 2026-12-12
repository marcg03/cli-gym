# Answer: Merge a fixed and a conditional part

```nix
config = lib.mkMerge [
  { lighthouses = [ "10.200.0.1" ]; }
  (lib.mkIf config.isLighthouse {
    listenPort = 4242;
    allowedUDPPorts = [ 4242 ];
  })
];
```

- `mkMerge` takes a list of definitions and merges them as if they came from
  separate modules. With `mkIf` it splits a module into always and sometimes.
- `//` is not the same: it replaces whole keys and can't merge with `mkIf`.

**Remember:** `lib.mkMerge [ always (lib.mkIf c sometimes) ]`.
