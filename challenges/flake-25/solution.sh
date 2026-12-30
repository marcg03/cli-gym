sed -i -e 's/self: super:/final: prev:/' -e 's/super\./prev./g' -e 's/self\.tool/final.tool/' site/flake.nix
