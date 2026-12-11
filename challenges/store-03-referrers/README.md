# Answer: Find what uses a package

```sh
nix-store -q --referrers "$(nix path-info -f pkgs.nix zlib)" > out.txt
```

- `--referrers` is the reverse of `--references`: who points at this path.
  `--referrers-closure` follows them all the way up. This stays legacy: the
  new CLI has no referrers query.
- Only paths in the store count: `minizip` uses zlib too but was never built.
- `nix path-info -f file.nix attr` prints the store path of a package without
  building it.

**Remember:** `nix-store -q --referrers` = who uses this path.
