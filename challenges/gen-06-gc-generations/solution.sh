nix-env -p system --delete-generations old >/dev/null 2>&1
nix-collect-garbage >/dev/null 2>&1
