mkdir web img
nix-build pkgs.nix -A app -o web/result >/dev/null 2>&1
nix-build pkgs.nix -A viewer -o img/result >/dev/null 2>&1
