# Answer: Protect a path from GC

```sh
mkdir -p roots
nix-store --add-root roots/tools -r "$(nix path-info -f pkgs.nix tools)"
```

- `--add-root` makes the symlink and registers it, like the result link of a
  build. `nix build -o roots/tools ...` does the same when you build.
- Delete the symlink and the root is gone.

**Remember:** `nix-store --add-root <link> -r <path>`.
