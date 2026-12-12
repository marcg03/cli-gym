# Answer: Take a fixed point

```nix
let lib = import <nixpkgs/lib>; in lib.fix (import ./base.nix)
```

- `lib.fix = f: let x = f x; in x`: laziness lets the result be passed to
  the function that builds it, as long as no value depends on itself.
- It is the core of nixpkgs: the package set, overlays, `makeExtensible`
  and `mkDerivation (finalAttrs: ...)` are all fixed points.

**Remember:** `lib.fix (self: { ... })` = a set that sees its own final values.
