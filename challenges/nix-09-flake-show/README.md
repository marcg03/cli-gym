# Answer: List a flake's outputs

```sh
nix flake show
```

- It lists outputs by type: packages, devShells, apps, nixosConfigurations...
  as a tree, or as JSON with `--json`. `--all-systems` shows every platform.

**Remember:** `nix flake show`.
