# Answer: See what a GC would delete

```sh
nix-store --gc --print-dead > out.txt
```

- `--print-dead` lists what no root reaches; `--print-live` is the rest.
  This stays legacy: `nix store gc --dry-run` only says how many paths would
  go, not which.
- The list includes `.drv` files: build recipes nothing needs any more.

**Remember:** `nix-store --gc --print-dead` = GC dry run.
