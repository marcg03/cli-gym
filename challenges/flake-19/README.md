# Answer: Build with no name

```nix
packages.${system} = {
  default = self.packages.${system}.tool;
  tool = ...;
};
```

- With no `#name`, `nix build`, `nix run` and `nix shell` use
  `packages.<system>.default` (`nix develop` uses `devShells.<system>.default`).
- `self` is the flake's own outputs, so one output can point to another.

**Remember:** `packages.<system>.default = self.packages.<system>.x;`.
