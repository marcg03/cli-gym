# Answer: An overlay misses a later change

```nix
final: prev: { banner = "*** ${final.greeting} ***"; }
```

- `prev` is the set before this overlay, so it misses every later overlay.
  `final` is the finished set, after all of them.
- Rule: `prev.x` only to change `x` itself; `final` for everything you
  depend on, so later overlays still reach it.

**Remember:** dependencies come from `final`.
