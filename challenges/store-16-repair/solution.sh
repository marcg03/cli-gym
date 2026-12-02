nix-store --repair-path "$(nix path-info -f pkgs.nix zlib)" >/dev/null 2>&1
