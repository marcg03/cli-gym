# Answer: Find what uses a package

```sh
nix-store -q --referrers "$(nix path-info -f pkgs.nix zlib)" > out.txt
```

- `--referrers` is the reverse of `--references`: who points at this path.
  `--referrers-closure` follows them all the way up. This stays legacy: the
  new CLI has no referrers query.
- Only paths in the store count: `minizip` uses zlib too but was never built.
- `nix path-info -f pkgs.nix zlib` evaluates attribute `zlib` of `pkgs.nix` and
  prints its store path. It takes any installable (`nixpkgs#zlib`, `.#tool`).
  It never builds or downloads: a path not in the store fails with "is not
  valid", even after printing "will be built". `nix eval --raw -f pkgs.nix
  zlib.outPath` prints the path either way.

**Remember:** `nix-store -q --referrers` = who uses this path.
