mkdir old
nix-build pkgs.nix -A app >/dev/null 2>&1
nix-build pkgs.nix -A old-tool -o old/result >/dev/null 2>&1
nix-build pkgs.nix -A scratch -A editor --no-out-link >/dev/null 2>&1
