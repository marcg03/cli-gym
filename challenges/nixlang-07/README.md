# Answer: Test whether an attribute exists

```nix
(import ./data.nix) ? tls
```

- `?` tests presence, not truth: `{ tls = false; } ? tls` is `true`.

**Remember:** `set ? attr` tests presence, not value.
