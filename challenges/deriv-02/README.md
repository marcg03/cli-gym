# Answer: Attributes become the builder's environment

```nix
message = "built by nix";
```

- Every attribute of a derivation is passed to the builder as an
  environment variable (lists are joined with spaces, paths are copied to
  the store, derivations become their output paths).
- The environment is otherwise nearly empty: no HOME (`/homeless-shelter`),
  PATH, or your variables.

**Remember:** derivation attributes = builder env vars.
