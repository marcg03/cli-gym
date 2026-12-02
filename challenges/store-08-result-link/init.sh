mkdir proj games
nix-build pkgs.nix -A app -o proj/result >/dev/null 2>&1
nix-build pkgs.nix -A big-game -o games/result >/dev/null 2>&1
nix-collect-garbage >/dev/null 2>&1
