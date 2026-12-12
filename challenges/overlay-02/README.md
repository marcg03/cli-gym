# Answer: Infinite recursion in an overlay

```nix
hello = prev.hello.overrideAttrs { doCheck = false; };
```

- `final.hello` is the result of this very definition, so it refers to itself.
  To change a package, start from `prev`.
- Use `final` for everything else (dependencies, other packages), so later
  overlays still apply to them.

**Remember:** overriding `x`? Start from `prev.x`.
