# Answer: Fall back when an attribute is missing

```nix
self: self.rev or self.dirtyRev or "unknown"
```

- `a.b or x` is `a.b` if it exists, otherwise `x`, and it chains. It only
  catches a missing attribute, not other errors.
- `a ? b` tests whether the attribute exists, if you need a bool.

**Remember:** `x.a or default`.
