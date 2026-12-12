# Answer: Put a number into a string

```nix
"workers: ${toString (import ./data.nix).workers}"
```

- `${ }` only takes strings and paths: `"${4}"` fails with `cannot coerce an
  integer to a string`. `toString` converts numbers, booleans and lists.

**Remember:** `${toString n}`.
