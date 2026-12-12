# Answer: Declare an app

```nix
apps.${system} = {
  default = {
    type = "app";
    program = "${self.packages.${system}.hello}/bin/hello";
  };
  # greet = ...
};
```

(Inside the existing `apps.${system} = { ... }`: Nix can't merge two
`apps.${system}...` lines, since `${system}` is a dynamic attribute.)

- An app is `{ type = "app"; program = "<absolute store path>"; }`; the
  program must be in the store, so take it from a package.
- `nix run` with no name looks for `apps.<system>.default`, then
  `packages.<system>.default`.

**Remember:** `apps.<system>.<name> = { type = "app"; program = "${pkg}/bin/x"; }`.
