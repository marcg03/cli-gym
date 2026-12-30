# Answer: A flake.nix that Nix refuses to read

```nix
{
  description = "...";
  outputs = { self }:
    let
      version = "3.2";
    in
    { ... };
}
```

- `flake.nix` must be a plain `{ ... }`, not an expression that produces one, so
  no `let` or function around it. Nix has to read `inputs` from it before it
  calls `outputs`.
- The same goes for `description` and `inputs`: written out, not computed
  (`"a" + "b"` is refused). Only `outputs` can hold any code you like.
- The only names allowed at the top are `description`, `inputs`, `outputs` and
  `nixConfig`.

**Remember:** in `flake.nix`, code goes inside `outputs`.
