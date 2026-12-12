# Answer: Make a function overridable

```nix
(import <nixpkgs/lib>).makeOverridable (import ./site.nix) { name = "blog"; }
```

- `lib.makeOverridable f args` calls `f args` and adds `.override`, which
  calls `f` again with changed arguments. `callPackage` uses it, which is
  why every package has `.override`.

**Remember:** `lib.makeOverridable f args` adds `.override`.
