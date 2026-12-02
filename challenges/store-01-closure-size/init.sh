nix-build pkgs.nix -A app >/dev/null 2>&1
nix-build pkgs.nix -A editor --no-out-link >/dev/null 2>&1
