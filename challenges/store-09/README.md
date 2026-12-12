# Answer: Protect a path from GC

```sh
nix build -o roots/tools "$(nix path-info -f pkgs.nix tools)"
```

- Given a store path that is already there, `nix build` builds nothing: it only
  makes the symlink and registers it as a GC root, like the result link of a
  build. `nix build -f pkgs.nix tools -o roots/tools` works too.
- Legacy: `nix-store --add-root roots/tools -r <path>`.
- Delete the symlink and the root is gone.

**Remember:** `nix build -o <link> <path>` = a GC root.
