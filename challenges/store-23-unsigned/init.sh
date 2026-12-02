nix-build pkgs.nix -A app >/dev/null 2>&1
nix copy --to "file://$PWD/cache" ./result >/dev/null 2>&1
rm result
nix-collect-garbage >/dev/null 2>&1
