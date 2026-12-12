# Answer: Fetch from a binary cache

```sh
nix build -f pkgs.nix app \
  --option extra-substituters "file://$PWD/cache" \
  --option extra-trusted-public-keys "$(cat cache.pub)"
```

- Before building a path, Nix asks each substituter (binary cache) for it, and
  accepts it only if it is signed by a trusted key.
- `--option` sets any nix.conf setting for one command; legacy `nix-build
  pkgs.nix -A app` takes the same flags. `nix path-info --sigs` shows the cache's signature on a fetched
  path, and `ultimate` on one built here.

**Remember:** `--option extra-substituters` + `extra-trusted-public-keys`.
