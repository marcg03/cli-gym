# Answer: Collect garbage

```sh
nix-collect-garbage        # or: nix store gc, nix-store --gc
```

- It deletes every path no root reaches, including old `.drv` files.
  Old generations are roots, so it frees little on a system with many of them:
  that is `nix-collect-garbage -d`.

**Remember:** `nix-collect-garbage` deletes what nothing roots.
