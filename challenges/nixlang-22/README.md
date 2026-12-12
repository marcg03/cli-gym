# Answer: Use a list with a broken element

```nix
builtins.length (import ./data.nix)
```

- Nix is lazy: `length` never looks at the elements, so the `throw` never runs.
  Printing the list would fail.

**Remember:** lazy: unused values are never computed.
