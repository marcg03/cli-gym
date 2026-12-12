# Answer: List a flake's outputs

```sh
nix flake show --json 2>/dev/null > out.txt
```

- It lists outputs by type: packages, devShells, apps, nixosConfigurations...
  as a tree, or as JSON with `--json`. `--all-systems` shows every platform.

**Remember:** `nix flake show`.
