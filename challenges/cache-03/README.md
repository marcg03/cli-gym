# Answer: Ask a cache what it has

```sh
for a in app tools editor; do
  nix path-info --store "file://$PWD/cache" "$(nix eval --raw -f pkgs.nix $a.outPath)" \
    >/dev/null 2>&1 && echo $a
done > out.txt
```

- `--store` points any command at another store, a binary cache included:
  `nix path-info --store https://cache.nixos.org /nix/store/...` tells you
  whether Hydra has built it yet.
- The store path comes from evaluation alone, so you can ask before building.

**Remember:** `nix path-info --store <cache> <path>` = is it cached?
