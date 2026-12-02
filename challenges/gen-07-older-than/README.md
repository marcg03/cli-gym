# Answer: Delete generations by age

```sh
nix-env -p system --list-generations       # 1 and 2: 40 and 30 days, 3: 20 days
nix-env -p system --delete-generations 14d
```

- Generation 3 is 20 days old but stays: it was the current one 14 days ago,
  so Nix keeps it to let you roll back to that moment.
- `nix-collect-garbage --delete-older-than 14d` is the same plus a GC, which is
  what `nix.gc.options` usually holds on NixOS.

**Remember:** `--delete-generations 14d` keeps what was current 14 days ago.
