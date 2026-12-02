nix-build pkgs.nix -A app >/dev/null 2>&1
nix-build pkgs.nix -A old-editor -A fonts --no-out-link >/dev/null 2>&1
