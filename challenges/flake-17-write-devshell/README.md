# Answer: Declare a named dev shell

```nix
devShells.${system} = {
  docs = shell "docs" { DOCS_PORT = "4000"; };
  # default = ...
};
```

- Dev shells live in `devShells.<system>.<name>`; with nixpkgs it is
  `pkgs.mkShell { packages = [ ... ]; DOCS_PORT = "4000"; }`, whose extra
  attributes become environment variables.

**Remember:** `devShells.<system>.<name>` → `nix develop .#name`.
