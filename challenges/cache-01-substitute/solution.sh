nix-build pkgs.nix -A app --option extra-substituters "file://$PWD/cache" \
  --option extra-trusted-public-keys "$(cat cache.pub)" >/dev/null 2>&1
