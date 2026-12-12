# Answer: Find what uses a package

```sh
nix-store -q --referrers "$(nix eval --raw -f pkgs.nix zlib.outPath)" > out.txt
```

- `--referrers` is the reverse of `--references`: who points at this path.
  `--referrers-closure` follows them all the way up. This stays legacy: the
  new CLI has no referrers query.
- Only paths in the store count: `minizip` uses zlib too but was never built.
- `nix eval --raw -f pkgs.nix zlib.outPath` computes zlib's store path
  without touching the store. `nix path-info -f pkgs.nix zlib` prints it too,
  but only once zlib is in the store.

**Remember:** `nix-store -q --referrers` = who uses this path.
