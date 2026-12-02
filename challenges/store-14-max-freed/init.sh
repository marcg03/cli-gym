nix-build pkgs.nix -A app >/dev/null 2>&1
for i in 1 2 3 4 5 6; do nix-build pkgs.nix -A cache-$i --no-out-link >/dev/null 2>&1; done
