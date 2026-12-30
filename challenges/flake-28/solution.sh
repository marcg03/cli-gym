sed -i 's/^        games = {/&\n          recurseForDerivations = true;/' site/flake.nix
