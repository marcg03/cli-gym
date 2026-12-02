mkdir proj
nix-build pkgs.nix -A app -o proj/result >/dev/null 2>&1
nix-instantiate pkgs.nix -A app --add-root proj/app.drv >/dev/null 2>&1
