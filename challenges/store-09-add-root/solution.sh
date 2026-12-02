mkdir -p roots
nix-store --add-root roots/tools -r "$(nix path-info -f pkgs.nix tools)" >/dev/null
