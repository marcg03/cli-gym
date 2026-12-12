nix build -o roots/tools "$(nix path-info -f pkgs.nix tools)" >/dev/null 2>&1
