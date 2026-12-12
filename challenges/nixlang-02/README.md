# Answer: Take several attributes from a set

```nix
let
  inherit (inputs) disko sops-nix;
in
```

- `inherit (set) a b;` is `a = set.a; b = set.b;`. It works in `let` and in
  attribute sets. Plain `inherit a;` takes `a` from the scope around it.
- Bindings are lazy: an inherited name that is never used is never looked up,
  even if it doesn't exist.

**Remember:** `inherit (inputs) a b;`
