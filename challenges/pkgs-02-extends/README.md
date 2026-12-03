# Answer: Change a fixed point from outside

```nix
let lib = import <nixpkgs/lib>;
in lib.fix (lib.extends (import ./change.nix) (import ./base.nix))
```

- `lib.extends overlay f` makes a new function whose `self` is the result
  after the overlay; `prev` is `f`'s set before it. Overlays work this way.
- `lib.fix base // { port = 8443; }` changes port but not `url`, which was
  already computed from the old one.

**Remember:** `lib.fix (lib.extends overlay base)`, not `//`.
