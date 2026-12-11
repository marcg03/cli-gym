# Answer: Delete generations older than two weeks

```sh
nix profile wipe-history --profile ./system --older-than 14d
```

- Nix takes an age in days only: `14d`. `2w` is an error, also in
  `nix-collect-garbage --delete-older-than` and `nix.gc.options` (where the
  nix-gc service then fails).
- Legacy: `nix-env -p system --delete-generations 14d`.

**Remember:** Nix ages are days only: `14d`.
