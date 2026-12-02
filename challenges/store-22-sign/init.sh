nix-build pkgs.nix -A app >/dev/null 2>&1
nix key generate-secret --key-name gym-1 > key.sec
