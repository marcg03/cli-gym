# Answer: Collect garbage

```sh
nix store gc
```

- It deletes every path no root reaches, including old `.drv` files.
  Old generations are roots, so it frees little on a system with many of them.
- Legacy: `nix-collect-garbage` or `nix-store --gc`. `nix-collect-garbage -d`
  stays common: it also deletes old generations, which `nix store gc` doesn't.

**Remember:** `nix store gc` deletes what nothing roots.
