# Answer: Use a binary cache for good

```sh
mkdir -p ~/.config/nix
cat >> ~/.config/nix/nix.conf <<EOF
extra-substituters = file://$PWD/cache
extra-trusted-public-keys = $(cat cache.pub)
EOF
nix build -f pkgs.nix app
```

- `extra-` adds to the list; plain `substituters =` replaces it and drops
  cache.nixos.org, the classic mistake.
- Legacy build: `nix-build pkgs.nix -A app`; it reads the same nix.conf.
- On NixOS: `nix.settings.extra-substituters` and
  `nix.settings.extra-trusted-public-keys`. Through the daemon, a user who
  isn't in `trusted-users` can only use caches listed in `trusted-substituters`.

**Remember:** `extra-substituters` + `extra-trusted-public-keys`, never bare `substituters`.
